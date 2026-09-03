/**
 * @name GHSA-4265-ccf5-phj5 reachability
 * @description Untrusted data flows into a Pack200CompressorInputStream constructor, which can loop forever and exhaust memory on a malformed stream.
 * @kind path-problem
 * @id java/reachability/ghsa-4265-ccf5-phj5
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa4265ccf5phj5Config implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(ClassInstanceExpr ctor |
      ctor.getConstructedType()
          .getSourceDeclaration()
          .hasQualifiedName("org.apache.commons.compress.compressors.pack200",
            "Pack200CompressorInputStream") and
      sink.asExpr() = ctor.getArgument(0)
    )
  }
}

module Ghsa4265ccf5phj5Flow = TaintTracking::Global<Ghsa4265ccf5phj5Config>;

import Ghsa4265ccf5phj5Flow::PathGraph

from Ghsa4265ccf5phj5Flow::PathNode source, Ghsa4265ccf5phj5Flow::PathNode sink
where Ghsa4265ccf5phj5Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-4265-ccf5-phj5"
