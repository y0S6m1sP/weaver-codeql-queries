/**
 * @name GHSA-c4r9-r8fh-9vj2 reachability
 * @description Untrusted data reaches SnakeYAML's YAML parser, which can be driven into a stack overflow by many open collection markers (CVE-2022-38749).
 * @kind path-problem
 * @id java/reachability/ghsa-c4r9-r8fh-9vj2
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsac4r9r8fh9vj2Config implements DataFlow::ConfigSig {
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

module Ghsac4r9r8fh9vj2Flow = TaintTracking::Global<Ghsac4r9r8fh9vj2Config>;

import Ghsac4r9r8fh9vj2Flow::PathGraph

from Ghsac4r9r8fh9vj2Flow::PathNode source, Ghsac4r9r8fh9vj2Flow::PathNode sink
where Ghsac4r9r8fh9vj2Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-c4r9-r8fh-9vj2"
