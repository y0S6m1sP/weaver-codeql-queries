/**
 * @name GHSA-7rjr-3q55-vv33 reachability
 * @description Untrusted data reaches MDC/ThreadContext storage. If PatternLayout uses context variable patterns, this can trigger a JNDI lookup (CVE-2021-45046).
 * @kind path-problem
 * @id java/reachability/ghsa-7rjr-3q55-vv33
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

private predicate isMdcOrThreadContextType(RefType t) {
  t.hasQualifiedName("org.slf4j", "MDC") or
  t.hasQualifiedName("org.apache.logging.log4j", "ThreadContext")
}

module Ghsa7rjr3q55vv33Config implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      isMdcOrThreadContextType(call.getMethod().getDeclaringType()) and
      (
        call.getMethod().hasName("put") and
        call.getMethod().getNumberOfParameters() >= 2 and
        sink.asExpr() = call.getArgument(1)
        or
        call.getMethod().hasName("putAll") and
        call.getMethod().getNumberOfParameters() = 1 and
        sink.asExpr() = call.getArgument(0)
      )
    )
  }
}

module Ghsa7rjr3q55vv33Flow = TaintTracking::Global<Ghsa7rjr3q55vv33Config>;

import Ghsa7rjr3q55vv33Flow::PathGraph

from Ghsa7rjr3q55vv33Flow::PathNode source, Ghsa7rjr3q55vv33Flow::PathNode sink
where Ghsa7rjr3q55vv33Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-7rjr-3q55-vv33"
