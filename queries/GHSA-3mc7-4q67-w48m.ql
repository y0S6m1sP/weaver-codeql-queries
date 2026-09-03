/**
 * @name GHSA-3mc7-4q67-w48m reachability
 * @description Untrusted data reaches SnakeYAML's YAML parser, which can be driven into excessive resource use by deeply nested content (CVE-2022-25857).
 * @kind path-problem
 * @id java/reachability/ghsa-3mc7-4q67-w48m
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa3mc74q67w48mConfig implements DataFlow::ConfigSig {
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

module Ghsa3mc74q67w48mFlow = TaintTracking::Global<Ghsa3mc74q67w48mConfig>;

import Ghsa3mc74q67w48mFlow::PathGraph

from Ghsa3mc74q67w48mFlow::PathNode source, Ghsa3mc74q67w48mFlow::PathNode sink
where Ghsa3mc74q67w48mFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-3mc7-4q67-w48m"
