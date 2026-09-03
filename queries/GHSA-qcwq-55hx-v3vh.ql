/**
 * @name GHSA-qcwq-55hx-v3vh reachability
 * @description Untrusted data reaches the SnappyInputStream constructor, whose chunk-length parsing did not reject a negative length before the fix (CVE-2023-34455).
 * @kind path-problem
 * @id java/reachability/ghsa-qcwq-55hx-v3vh
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsaqcwq55hxv3vhConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(ClassInstanceExpr ctor |
      ctor.getConstructedType().hasQualifiedName("org.xerial.snappy", "SnappyInputStream") and
      sink.asExpr() = ctor.getArgument(0)
    )
  }
}

module Ghsaqcwq55hxv3vhFlow = TaintTracking::Global<Ghsaqcwq55hxv3vhConfig>;

import Ghsaqcwq55hxv3vhFlow::PathGraph

from Ghsaqcwq55hxv3vhFlow::PathNode source, Ghsaqcwq55hxv3vhFlow::PathNode sink
where Ghsaqcwq55hxv3vhFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-qcwq-55hx-v3vh"
