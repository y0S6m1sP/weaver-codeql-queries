/**
 * @name GHSA-j288-q9x7-2f5v reachability
 * @description Untrusted class name reaches ClassUtils.getClass, which can trigger deep recursion and a stack overflow.
 * @kind path-problem
 * @id java/reachability/ghsa-j288-q9x7-2f5v
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsaj288q9x72f5vConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod().getDeclaringType().hasQualifiedName("org.apache.commons.lang3", "ClassUtils") and
      call.getMethod().hasName("getClass") and
      (
        call.getMethod().getParameter(0).getType() instanceof TypeString and
        sink.asExpr() = call.getArgument(0)
        or
        not call.getMethod().getParameter(0).getType() instanceof TypeString and
        sink.asExpr() = call.getArgument(1)
      )
    )
  }
}

module Ghsaj288q9x72f5vFlow = TaintTracking::Global<Ghsaj288q9x72f5vConfig>;

import Ghsaj288q9x72f5vFlow::PathGraph

from Ghsaj288q9x72f5vFlow::PathNode source, Ghsaj288q9x72f5vFlow::PathNode sink
where Ghsaj288q9x72f5vFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-j288-q9x7-2f5v"
