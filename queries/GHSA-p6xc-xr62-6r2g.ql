/**
 * @name GHSA-p6xc-xr62-6r2g reachability
 * @description Untrusted data reaches MDC/ThreadContext storage. If PatternLayout uses a context lookup pattern, this can cause an infinite recursion denial of service (CVE-2021-45105).
 * @kind path-problem
 * @id java/reachability/ghsa-p6xc-xr62-6r2g
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

private predicate isMdcOrThreadContextType(RefType t) {
  t.hasQualifiedName("org.slf4j", "MDC") or
  t.hasQualifiedName("org.apache.logging.log4j", "ThreadContext")
}

module Ghsap6xcxr626r2gConfig implements DataFlow::ConfigSig {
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
        or
        call.getMethod().hasName("setContextMap") and
        call.getMethod().getNumberOfParameters() = 1 and
        sink.asExpr() = call.getArgument(0)
      )
    )
  }
}

module Ghsap6xcxr626r2gFlow = TaintTracking::Global<Ghsap6xcxr626r2gConfig>;

import Ghsap6xcxr626r2gFlow::PathGraph

from Ghsap6xcxr626r2gFlow::PathNode source, Ghsap6xcxr626r2gFlow::PathNode sink
where Ghsap6xcxr626r2gFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-p6xc-xr62-6r2g"
