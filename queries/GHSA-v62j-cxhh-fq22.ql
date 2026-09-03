/**
 * @name GHSA-v62j-cxhh-fq22 reachability
 * @description Untrusted data reaches graphql.GraphQL.execute, whose parsing and validation can spend excessive CPU on a crafted query (CVE-2022-37734).
 * @kind path-problem
 * @id java/reachability/ghsa-v62j-cxhh-fq22
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsav62jcxhhfq22Config implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod().getDeclaringType().hasQualifiedName("graphql", "GraphQL") and
      call.getMethod().hasName("execute") and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsav62jcxhhfq22Flow = TaintTracking::Global<Ghsav62jcxhhfq22Config>;

import Ghsav62jcxhhfq22Flow::PathGraph

from Ghsav62jcxhhfq22Flow::PathNode source, Ghsav62jcxhhfq22Flow::PathNode sink
where Ghsav62jcxhhfq22Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-v62j-cxhh-fq22"
