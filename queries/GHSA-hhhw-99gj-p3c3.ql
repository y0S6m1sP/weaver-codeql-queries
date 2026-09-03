/**
 * @name GHSA-hhhw-99gj-p3c3 reachability
 * @description Untrusted data reaches SnakeYAML's YAML parser, which can be driven into a stack overflow by crafted content (CVE-2022-38750).
 * @kind path-problem
 * @id java/reachability/ghsa-hhhw-99gj-p3c3
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsahhhw99gjp3c3Config implements DataFlow::ConfigSig {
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

module Ghsahhhw99gjp3c3Flow = TaintTracking::Global<Ghsahhhw99gjp3c3Config>;

import Ghsahhhw99gjp3c3Flow::PathGraph

from Ghsahhhw99gjp3c3Flow::PathNode source, Ghsahhhw99gjp3c3Flow::PathNode sink
where Ghsahhhw99gjp3c3Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-hhhw-99gj-p3c3"
