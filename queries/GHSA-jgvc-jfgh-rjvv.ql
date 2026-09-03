/**
 * @name GHSA-jgvc-jfgh-rjvv reachability
 * @description Untrusted compact JWT/JWE data reaching jose4j parsing, where accepting the RSA1_5 key-management algorithm exposes a Bleichenbacher-style padding oracle attack.
 * @kind path-problem
 * @id java/reachability/ghsa-jgvc-jfgh-rjvv
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module GhsajgvcjfghrjvvConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod().getDeclaringType().hasQualifiedName("org.jose4j.jwx", "JsonWebStructure") and
      call.getMethod().hasName(["setCompactSerialization", "fromCompactSerialization"]) and
      sink.asExpr() = call.getArgument(0)
    )
    or
    exists(MethodCall call |
      call.getMethod().getDeclaringType().hasQualifiedName("org.jose4j.jwt.consumer", "JwtConsumer") and
      call.getMethod().hasName(["process", "processToClaims"]) and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module GhsajgvcjfghrjvvFlow = TaintTracking::Global<GhsajgvcjfghrjvvConfig>;

import GhsajgvcjfghrjvvFlow::PathGraph

from GhsajgvcjfghrjvvFlow::PathNode source, GhsajgvcjfghrjvvFlow::PathNode sink
where GhsajgvcjfghrjvvFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-jgvc-jfgh-rjvv"
