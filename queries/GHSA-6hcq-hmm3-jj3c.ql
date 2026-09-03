/**
 * @name GHSA-6hcq-hmm3-jj3c reachability
 * @description Untrusted data reaching the id/event/name/comment field of an SSE event builder can inject a newline and forge extra SSE fields or events in the stream (CVE-2026-22735).
 * @kind path-problem
 * @id java/reachability/ghsa-6hcq-hmm3-jj3c
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa6hcqhmm3jj3cConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod()
          .getDeclaringType()
          .getSourceDeclaration()
          .hasQualifiedName("org.springframework.http.codec", "ServerSentEvent$Builder") and
      call.getMethod().hasName(["id", "event"]) and
      sink.asExpr() = call.getArgument(0)
    )
    or
    exists(MethodCall call |
      call.getMethod()
          .getDeclaringType()
          .getSourceDeclaration()
          .hasQualifiedName("org.springframework.web.servlet.mvc.method.annotation",
            "SseEmitter$SseEventBuilder") and
      call.getMethod().hasName(["id", "name", "comment"]) and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsa6hcqhmm3jj3cFlow = TaintTracking::Global<Ghsa6hcqhmm3jj3cConfig>;

import Ghsa6hcqhmm3jj3cFlow::PathGraph

from Ghsa6hcqhmm3jj3cFlow::PathNode source, Ghsa6hcqhmm3jj3cFlow::PathNode sink
where Ghsa6hcqhmm3jj3cFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-6hcq-hmm3-jj3c"
