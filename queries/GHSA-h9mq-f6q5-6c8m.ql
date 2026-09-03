/**
 * @name GHSA-h9mq-f6q5-6c8m reachability
 * @description Untrusted data reaches graphql.GraphQL.execute, where a crafted introspection query can bypass the good-faith introspection depth guard (CVE-2024-40094).
 * @kind path-problem
 * @id java/reachability/ghsa-h9mq-f6q5-6c8m
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsah9mqf6q56c8mConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod().getDeclaringType().hasQualifiedName("graphql", "GraphQL") and
      call.getMethod().hasName("execute") and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsah9mqf6q56c8mFlow = TaintTracking::Global<Ghsah9mqf6q56c8mConfig>;

import Ghsah9mqf6q56c8mFlow::PathGraph

from Ghsah9mqf6q56c8mFlow::PathNode source, Ghsah9mqf6q56c8mFlow::PathNode sink
where Ghsah9mqf6q56c8mFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-h9mq-f6q5-6c8m"
