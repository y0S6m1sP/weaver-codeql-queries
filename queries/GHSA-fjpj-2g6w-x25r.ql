/**
 * @name GHSA-fjpj-2g6w-x25r reachability
 * @description Untrusted data reaches an array-length-sensitive Snappy.compress overload, which could integer-overflow its size calculation before the fix (CVE-2023-34454).
 * @kind path-problem
 * @id java/reachability/ghsa-fjpj-2g6w-x25r
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsafjpj2g6wx25rConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod().getDeclaringType().hasQualifiedName("org.xerial.snappy", "Snappy") and
      call.getMethod().hasName("compress") and
      call.getMethod()
          .getParameter(0)
          .getType()
          .(Array)
          .getElementType()
          .(PrimitiveType)
          .hasName(["char", "double", "float", "int", "long", "short"]) and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsafjpj2g6wx25rFlow = TaintTracking::Global<Ghsafjpj2g6wx25rConfig>;

import Ghsafjpj2g6wx25rFlow::PathGraph

from Ghsafjpj2g6wx25rFlow::PathNode source, Ghsafjpj2g6wx25rFlow::PathNode sink
where Ghsafjpj2g6wx25rFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-fjpj-2g6w-x25r"
