/**
 * @name GHSA-h376-j262-vhq6 reachability
 * @description Untrusted data flows into H2's JdbcUtils.getConnection, whose driver argument can be abused for a JNDI lookup that leads to remote code execution.
 * @kind path-problem
 * @id java/reachability/ghsa-h376-j262-vhq6
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsah376j262vhq6Config implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod().getDeclaringType().hasQualifiedName("org.h2.util", "JdbcUtils") and
      call.getMethod().hasName("getConnection") and
      sink.asExpr() = call.getArgument([0, 1])
    )
  }
}

module Ghsah376j262vhq6Flow = TaintTracking::Global<Ghsah376j262vhq6Config>;

import Ghsah376j262vhq6Flow::PathGraph

from Ghsah376j262vhq6Flow::PathNode source, Ghsah376j262vhq6Flow::PathNode sink
where Ghsah376j262vhq6Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-h376-j262-vhq6"
