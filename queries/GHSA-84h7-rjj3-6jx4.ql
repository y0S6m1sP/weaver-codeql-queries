/**
 * @name GHSA-84h7-rjj3-6jx4 reachability
 * @description Untrusted data reaches the uri constructor argument of DefaultHttpRequest or DefaultFullHttpRequest, which is not validated and can allow CRLF request injection (CVE-2025-67735).
 * @kind path-problem
 * @id java/reachability/ghsa-84h7-rjj3-6jx4
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa84h7rjj36jx4Config implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(ClassInstanceExpr ctor |
      ctor.getConstructedType()
          .getSourceDeclaration()
          .hasQualifiedName("io.netty.handler.codec.http",
            ["DefaultHttpRequest", "DefaultFullHttpRequest"]) and
      sink.asExpr() = ctor.getArgument(2)
    )
  }
}

module Ghsa84h7rjj36jx4Flow = TaintTracking::Global<Ghsa84h7rjj36jx4Config>;

import Ghsa84h7rjj36jx4Flow::PathGraph

from Ghsa84h7rjj36jx4Flow::PathNode source, Ghsa84h7rjj36jx4Flow::PathNode sink
where Ghsa84h7rjj36jx4Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-84h7-rjj3-6jx4"
