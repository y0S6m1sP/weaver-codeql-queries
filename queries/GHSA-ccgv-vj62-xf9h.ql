/**
 * @name GHSA-ccgv-vj62-xf9h reachability
 * @description Untrusted data reaches UriComponentsBuilder's URL parser, whose relaxed userinfo/host regex parsing can disagree with other URL parsers and bypass host validation checks (CVE-2024-22243).
 * @kind path-problem
 * @id java/reachability/ghsa-ccgv-vj62-xf9h
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsaccgvvj62xf9hConfig implements DataFlow::ConfigSig {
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

module Ghsaccgvvj62xf9hFlow = TaintTracking::Global<Ghsaccgvvj62xf9hConfig>;

import Ghsaccgvvj62xf9hFlow::PathGraph

from Ghsaccgvvj62xf9hFlow::PathNode source, Ghsaccgvvj62xf9hFlow::PathNode sink
where Ghsaccgvvj62xf9hFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-ccgv-vj62-xf9h"
