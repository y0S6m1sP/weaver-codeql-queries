/**
 * @name GHSA-6qvw-249j-h44c reachability
 * @description Untrusted compact JWT/JWE data reaching jose4j parsing, where a huge PBES2 iteration count in the token header can cause a denial-of-service (CVE-2023-51775).
 * @kind path-problem
 * @id java/reachability/ghsa-6qvw-249j-h44c
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa6qvw249jh44cConfig implements DataFlow::ConfigSig {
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

module Ghsa6qvw249jh44cFlow = TaintTracking::Global<Ghsa6qvw249jh44cConfig>;

import Ghsa6qvw249jh44cFlow::PathGraph

from Ghsa6qvw249jh44cFlow::PathNode source, Ghsa6qvw249jh44cFlow::PathNode sink
where Ghsa6qvw249jh44cFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-6qvw-249j-h44c"
