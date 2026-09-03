/**
 * @name GHSA-hgjh-9rj2-g67j reachability
 * @description Untrusted data reaches UriComponentsBuilder's URL parser, whose host parsing can disagree with other URL parsers and bypass host validation checks (CVE-2024-22259).
 * @kind path-problem
 * @id java/reachability/ghsa-hgjh-9rj2-g67j
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsahgjh9rj2g67jConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod()
          .getDeclaringType()
          .getSourceDeclaration()
          .hasQualifiedName("org.springframework.web.util", "UriComponentsBuilder") and
      call.getMethod().hasName(["fromUriString", "fromHttpUrl"]) and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsahgjh9rj2g67jFlow = TaintTracking::Global<Ghsahgjh9rj2g67jConfig>;

import Ghsahgjh9rj2g67jFlow::PathGraph

from Ghsahgjh9rj2g67jFlow::PathNode source, Ghsahgjh9rj2g67jFlow::PathNode sink
where Ghsahgjh9rj2g67jFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-hgjh-9rj2-g67j"
