/**
 * @name GHSA-p4qx-6w5p-4rj2 reachability
 * @description Untrusted data reaches graphql.GraphQL.execute, whose parser can be forced into a stack-overflowing recursion by a deeply nested query (CVE-2023-28867).
 * @kind path-problem
 * @id java/reachability/ghsa-p4qx-6w5p-4rj2
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsap4qx6w5p4rj2Config implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod().getDeclaringType().hasQualifiedName("graphql", "GraphQL") and
      call.getMethod().hasName("execute") and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsap4qx6w5p4rj2Flow = TaintTracking::Global<Ghsap4qx6w5p4rj2Config>;

import Ghsap4qx6w5p4rj2Flow::PathGraph

from Ghsap4qx6w5p4rj2Flow::PathNode source, Ghsap4qx6w5p4rj2Flow::PathNode sink
where Ghsap4qx6w5p4rj2Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-p4qx-6w5p-4rj2"
