/**
 * @name GHSA-3x8x-79m2-3w2w reachability
 * @description Untrusted bytes reach a java.io.ObjectInputStream constructor; if the deserialized object graph contains a Jackson JsonNode, its serialization helper can allocate up to 2 GB per read (CVE-2021-46877).
 * @kind path-problem
 * @id java/reachability/ghsa-3x8x-79m2-3w2w
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa3x8x79m23w2wConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(ClassInstanceExpr ctor |
      ctor.getConstructedType()
          .getSourceDeclaration()
          .hasQualifiedName("java.io", "ObjectInputStream") and
      sink.asExpr() = ctor.getArgument(0)
    )
  }
}

module Ghsa3x8x79m23w2wFlow = TaintTracking::Global<Ghsa3x8x79m23w2wConfig>;

import Ghsa3x8x79m23w2wFlow::PathGraph

from Ghsa3x8x79m23w2wFlow::PathNode source, Ghsa3x8x79m23w2wFlow::PathNode sink
where Ghsa3x8x79m23w2wFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-3x8x-79m2-3w2w"
