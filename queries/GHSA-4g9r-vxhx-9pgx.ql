/**
 * @name GHSA-4g9r-vxhx-9pgx reachability
 * @description Untrusted data flows into a DumpArchiveInputStream constructor, which can loop forever on a corrupted DUMP archive.
 * @kind path-problem
 * @id java/reachability/ghsa-4g9r-vxhx-9pgx
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa4g9rvxhx9pgxConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(ClassInstanceExpr ctor |
      ctor.getConstructedType()
          .getSourceDeclaration()
          .hasQualifiedName("org.apache.commons.compress.archivers.dump", "DumpArchiveInputStream") and
      sink.asExpr() = ctor.getArgument(0)
    )
  }
}

module Ghsa4g9rvxhx9pgxFlow = TaintTracking::Global<Ghsa4g9rvxhx9pgxConfig>;

import Ghsa4g9rvxhx9pgxFlow::PathGraph

from Ghsa4g9rvxhx9pgxFlow::PathNode source, Ghsa4g9rvxhx9pgxFlow::PathNode sink
where Ghsa4g9rvxhx9pgxFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-4g9r-vxhx-9pgx"
