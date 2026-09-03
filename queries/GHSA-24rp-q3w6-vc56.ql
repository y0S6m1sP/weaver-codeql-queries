/**
 * @name GHSA-24rp-q3w6-vc56 reachability
 * @description Tainted data reaching PreparedStatement.setString can enable pgjdbc simple query mode SQL injection.
 * @kind path-problem
 * @id java/reachability/ghsa-24rp-q3w6-vc56
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa24rpq3w6vc56Config implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod().getDeclaringType().hasQualifiedName("java.sql", "PreparedStatement") and
      call.getMethod().hasName("setString") and
      sink.asExpr() = call.getArgument(1)
    )
  }
}

module Ghsa24rpq3w6vc56Flow = TaintTracking::Global<Ghsa24rpq3w6vc56Config>;

import Ghsa24rpq3w6vc56Flow::PathGraph

from Ghsa24rpq3w6vc56Flow::PathNode source, Ghsa24rpq3w6vc56Flow::PathNode sink
where Ghsa24rpq3w6vc56Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-24rp-q3w6-vc56"
