/**
 * @name GHSA-2wrp-6fg6-hmc5 reachability
 * @description Untrusted data reaches UriComponentsBuilder's URL parser, whose host parsing can disagree with other URL parsers and bypass host validation checks (CVE-2024-22262).
 * @kind path-problem
 * @id java/reachability/ghsa-2wrp-6fg6-hmc5
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa2wrp6fg6hmc5Config implements DataFlow::ConfigSig {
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

module Ghsa2wrp6fg6hmc5Flow = TaintTracking::Global<Ghsa2wrp6fg6hmc5Config>;

import Ghsa2wrp6fg6hmc5Flow::PathGraph

from Ghsa2wrp6fg6hmc5Flow::PathNode source, Ghsa2wrp6fg6hmc5Flow::PathNode sink
where Ghsa2wrp6fg6hmc5Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-2wrp-6fg6-hmc5"
