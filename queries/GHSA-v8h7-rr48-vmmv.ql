/**
 * @name GHSA-v8h7-rr48-vmmv reachability
 * @description Untrusted data reaches HttpRequest.setUri(), which does not validate the uri and can allow CRLF request injection (CVE-2026-41417).
 * @kind path-problem
 * @id java/reachability/ghsa-v8h7-rr48-vmmv
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsav8h7rr48vmmvConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod().hasName("setUri") and
      call.getMethod()
          .getDeclaringType()
          .getAnAncestor()
          .hasQualifiedName("io.netty.handler.codec.http", "HttpRequest") and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsav8h7rr48vmmvFlow = TaintTracking::Global<Ghsav8h7rr48vmmvConfig>;

import Ghsav8h7rr48vmmvFlow::PathGraph

from Ghsav8h7rr48vmmvFlow::PathNode source, Ghsav8h7rr48vmmvFlow::PathNode sink
where Ghsav8h7rr48vmmvFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-v8h7-rr48-vmmv"
