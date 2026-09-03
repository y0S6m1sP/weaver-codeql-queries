/**
 * @name GHSA-jfh8-c2jp-5v3q reachability
 * @description Untrusted data reaches a Log4j2 or SLF4J logging call. This can trigger a JNDI lookup (Log4Shell / CVE-2021-44228).
 * @kind path-problem
 * @id java/reachability/ghsa-jfh8-c2jp-5v3q
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

private predicate isLog4jOrSlf4jLoggerType(RefType t) {
  t.hasQualifiedName("org.apache.logging.log4j", "Logger") or
  t.hasQualifiedName("org.apache.logging.log4j.spi", "ExtendedLogger") or
  t.hasQualifiedName("org.slf4j", "Logger")
}

private predicate isLoggingCall(MethodCall call) {
  isLog4jOrSlf4jLoggerType(call.getMethod().getDeclaringType().getAnAncestor()) and
  call.getMethod().hasName(["trace", "debug", "info", "warn", "error", "fatal", "log"])
}

private predicate isNonMessageParam(Method m, int i) {
  exists(Parameter p |
    p = m.getParameter(i) and
    (
      p.getType().(RefType).hasQualifiedName("org.apache.logging.log4j", "Level") or
      p.getType().(RefType).hasQualifiedName("org.apache.logging.log4j", "Marker") or
      p.getType().(RefType).hasQualifiedName("org.slf4j", "Marker")
    )
  )
}

module Ghsajfh8c2jp5v3qConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call, int i |
      isLoggingCall(call) and
      sink.asExpr() = call.getArgument(i) and
      not (
        i < call.getMethod().getNumberOfParameters() and
        isNonMessageParam(call.getMethod(), i)
      )
    )
  }
}

module Ghsajfh8c2jp5v3qFlow = TaintTracking::Global<Ghsajfh8c2jp5v3qConfig>;

import Ghsajfh8c2jp5v3qFlow::PathGraph

from Ghsajfh8c2jp5v3qFlow::PathNode source, Ghsajfh8c2jp5v3qFlow::PathNode sink
where Ghsajfh8c2jp5v3qFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-jfh8-c2jp-5v3q"
