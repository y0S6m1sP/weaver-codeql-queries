/**
 * @name GHSA-9cmq-m9j5-mvww reachability
 * @description Untrusted input reaching SpEL parseExpression can cause resource exhaustion when the app evaluates user-supplied SpEL expressions (CVE-2024-38808).
 * @kind path-problem
 * @id java/reachability/ghsa-9cmq-m9j5-mvww
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa9cmqm9j5mvwwConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod().hasName("parseExpression") and
      call.getMethod()
          .getDeclaringType()
          .getAnAncestor()
          .hasQualifiedName("org.springframework.expression", "ExpressionParser") and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsa9cmqm9j5mvwwFlow = TaintTracking::Global<Ghsa9cmqm9j5mvwwConfig>;

import Ghsa9cmqm9j5mvwwFlow::PathGraph

from Ghsa9cmqm9j5mvwwFlow::PathNode source, Ghsa9cmqm9j5mvwwFlow::PathNode sink
where Ghsa9cmqm9j5mvwwFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-9cmq-m9j5-mvww"
