/**
 * @name GHSA-gwrp-pvrq-jmwv reachability
 * @description Flags untrusted data flowing into FilenameUtils.normalize, which can leave a leading '../' in its result.
 * @kind path-problem
 * @id java/reachability/ghsa-gwrp-pvrq-jmwv
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module GhsagwrppvrqjmwvConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod().getDeclaringType().hasQualifiedName("org.apache.commons.io", "FilenameUtils") and
      call.getMethod().hasName("normalize") and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module GhsagwrppvrqjmwvFlow = TaintTracking::Global<GhsagwrppvrqjmwvConfig>;

import GhsagwrppvrqjmwvFlow::PathGraph

from GhsagwrppvrqjmwvFlow::PathNode source, GhsagwrppvrqjmwvFlow::PathNode sink
where GhsagwrppvrqjmwvFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-gwrp-pvrq-jmwv"
