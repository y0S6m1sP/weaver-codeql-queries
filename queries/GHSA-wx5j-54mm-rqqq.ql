/**
 * @name GHSA-wx5j-54mm-rqqq reachability
 * @description Untrusted data reaches HttpHeaders.add() or set() as a header name, which Netty could silently sanitize instead of rejecting, hiding an invalid header from the next hop (CVE-2021-43797).
 * @kind path-problem
 * @id java/reachability/ghsa-wx5j-54mm-rqqq
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsawx5j54mmrqqqConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod().hasName(["add", "set"]) and
      call.getMethod()
          .getDeclaringType()
          .getAnAncestor()
          .hasQualifiedName("io.netty.handler.codec.http", "HttpHeaders") and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsawx5j54mmrqqqFlow = TaintTracking::Global<Ghsawx5j54mmrqqqConfig>;

import Ghsawx5j54mmrqqqFlow::PathGraph

from Ghsawx5j54mmrqqqFlow::PathNode source, Ghsawx5j54mmrqqqFlow::PathNode sink
where Ghsawx5j54mmrqqqFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-wx5j-54mm-rqqq"
