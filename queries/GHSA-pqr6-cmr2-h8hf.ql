/**
 * @name GHSA-pqr6-cmr2-h8hf reachability
 * @description Untrusted data reaches an array-length-sensitive BitShuffle.shuffle overload, which could integer-overflow its size calculation before the fix (CVE-2023-34453).
 * @kind path-problem
 * @id java/reachability/ghsa-pqr6-cmr2-h8hf
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsapqr6cmr2h8hfConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod().getDeclaringType().hasQualifiedName("org.xerial.snappy", "BitShuffle") and
      call.getMethod().hasName("shuffle") and
      call.getMethod()
          .getParameter(0)
          .getType()
          .(Array)
          .getElementType()
          .(PrimitiveType)
          .hasName(["short", "int", "long", "float", "double"]) and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsapqr6cmr2h8hfFlow = TaintTracking::Global<Ghsapqr6cmr2h8hfConfig>;

import Ghsapqr6cmr2h8hfFlow::PathGraph

from Ghsapqr6cmr2h8hfFlow::PathNode source, Ghsapqr6cmr2h8hfFlow::PathNode sink
where Ghsapqr6cmr2h8hfFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-pqr6-cmr2-h8hf"
