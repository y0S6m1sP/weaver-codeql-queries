/**
 * @name GHSA-9w3m-gqgf-c4p9 reachability
 * @description Untrusted data reaches SnakeYAML's YAML parser, which can be driven into a stack overflow by deeply recursive content (CVE-2022-38752).
 * @kind path-problem
 * @id java/reachability/ghsa-9w3m-gqgf-c4p9
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa9w3mgqgfc4p9Config implements DataFlow::ConfigSig {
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

module Ghsa9w3mgqgfc4p9Flow = TaintTracking::Global<Ghsa9w3mgqgfc4p9Config>;

import Ghsa9w3mgqgfc4p9Flow::PathGraph

from Ghsa9w3mgqgfc4p9Flow::PathNode source, Ghsa9w3mgqgfc4p9Flow::PathNode sink
where Ghsa9w3mgqgfc4p9Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-9w3m-gqgf-c4p9"
