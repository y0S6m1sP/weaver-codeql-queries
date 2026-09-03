/**
 * @name GHSA-45q3-82m4-75jr reachability
 * @description Untrusted data reaches HttpHeaders.add() or set() as a header value used to build an HttpProxyHandler CONNECT request, which is not validated for CRLF characters (CVE-2026-42578).
 * @kind path-problem
 * @id java/reachability/ghsa-45q3-82m4-75jr
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa45q382m475jrConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod().hasName(["add", "set"]) and
      call.getMethod()
          .getDeclaringType()
          .getAnAncestor()
          .hasQualifiedName("io.netty.handler.codec.http", "HttpHeaders") and
      sink.asExpr() = call.getArgument(1)
    )
  }
}

module Ghsa45q382m475jrFlow = TaintTracking::Global<Ghsa45q382m475jrConfig>;

import Ghsa45q382m475jrFlow::PathGraph

from Ghsa45q382m475jrFlow::PathNode source, Ghsa45q382m475jrFlow::PathNode sink
where Ghsa45q382m475jrFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-45q3-82m4-75jr"
