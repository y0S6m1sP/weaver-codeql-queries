/**
 * @name GHSA-98wm-3w3q-mw94 reachability
 * @description Untrusted data reaches SnakeYAML's YAML parser, which can be driven into a stack overflow by deeply recursive content (CVE-2022-38751).
 * @kind path-problem
 * @id java/reachability/ghsa-98wm-3w3q-mw94
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa98wm3w3qmw94Config implements DataFlow::ConfigSig {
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

module Ghsa98wm3w3qmw94Flow = TaintTracking::Global<Ghsa98wm3w3qmw94Config>;

import Ghsa98wm3w3qmw94Flow::PathGraph

from Ghsa98wm3w3qmw94Flow::PathNode source, Ghsa98wm3w3qmw94Flow::PathNode sink
where Ghsa98wm3w3qmw94Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-98wm-3w3q-mw94"
