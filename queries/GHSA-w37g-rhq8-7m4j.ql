/**
 * @name GHSA-w37g-rhq8-7m4j reachability
 * @description Untrusted data reaches SnakeYAML's YAML parser, which can be driven into a stack overflow by crafted content (CVE-2022-41854).
 * @kind path-problem
 * @id java/reachability/ghsa-w37g-rhq8-7m4j
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsaw37grhq87m4jConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod()
          .getDeclaringType()
          .getSourceDeclaration()
          .hasQualifiedName("org.yaml.snakeyaml", "Yaml") and
      call.getMethod().hasName(["load", "loadAs", "loadAll"]) and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsaw37grhq87m4jFlow = TaintTracking::Global<Ghsaw37grhq87m4jConfig>;

import Ghsaw37grhq87m4jFlow::PathGraph

from Ghsaw37grhq87m4jFlow::PathNode source, Ghsaw37grhq87m4jFlow::PathNode sink
where Ghsaw37grhq87m4jFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-w37g-rhq8-7m4j"
