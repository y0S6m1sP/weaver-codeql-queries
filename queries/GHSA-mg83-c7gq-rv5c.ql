/**
 * @name GHSA-mg83-c7gq-rv5c reachability
 * @description Untrusted data reaching BCryptPasswordEncoder.encode/matches can be silently truncated to 72 bytes before hashing, weakening password checks for long passwords (CVE-2025-22228).
 * @kind path-problem
 * @id java/reachability/ghsa-mg83-c7gq-rv5c
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsamg83c7gqrv5cConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod()
          .getDeclaringType()
          .hasQualifiedName("org.springframework.security.crypto.bcrypt", "BCryptPasswordEncoder") and
      call.getMethod().hasName(["encode", "matches"]) and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsamg83c7gqrv5cFlow = TaintTracking::Global<Ghsamg83c7gqrv5cConfig>;

import Ghsamg83c7gqrv5cFlow::PathGraph

from Ghsamg83c7gqrv5cFlow::PathNode source, Ghsamg83c7gqrv5cFlow::PathNode sink
where Ghsamg83c7gqrv5cFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-mg83-c7gq-rv5c"
