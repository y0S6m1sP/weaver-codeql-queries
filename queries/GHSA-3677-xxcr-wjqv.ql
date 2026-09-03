/**
 * @name GHSA-3677-xxcr-wjqv reachability
 * @description Untrusted compact JWT/JWE data reaching jose4j parsing, where an unbounded decompression of the 'zip' header can cause a zip-bomb denial-of-service (CVE-2024-29371).
 * @kind path-problem
 * @id java/reachability/ghsa-3677-xxcr-wjqv
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa3677xxcrwjqvConfig implements DataFlow::ConfigSig {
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

module Ghsa3677xxcrwjqvFlow = TaintTracking::Global<Ghsa3677xxcrwjqvConfig>;

import Ghsa3677xxcrwjqvFlow::PathGraph

from Ghsa3677xxcrwjqvFlow::PathNode source, Ghsa3677xxcrwjqvFlow::PathNode sink
where Ghsa3677xxcrwjqvFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-3677-xxcr-wjqv"
