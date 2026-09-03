/**
 * @name GHSA-55g7-9cwv-5qfv reachability
 * @description Untrusted data reaches the SnappyInputStream constructor, whose chunk-length parsing did not reject an overly large positive length before the fix (CVE-2023-43642).
 * @kind path-problem
 * @id java/reachability/ghsa-55g7-9cwv-5qfv
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa55g79cwv5qfvConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(ClassInstanceExpr ctor |
      ctor.getConstructedType().hasQualifiedName("org.xerial.snappy", "SnappyInputStream") and
      sink.asExpr() = ctor.getArgument(0)
    )
  }
}

module Ghsa55g79cwv5qfvFlow = TaintTracking::Global<Ghsa55g79cwv5qfvConfig>;

import Ghsa55g79cwv5qfvFlow::PathGraph

from Ghsa55g79cwv5qfvFlow::PathNode source, Ghsa55g79cwv5qfvFlow::PathNode sink
where Ghsa55g79cwv5qfvFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-55g7-9cwv-5qfv"
