/**
 * @name GHSA-78wr-2p64-hpwj reachability
 * @description Flags untrusted data flowing into XmlStreamReader, whose encoding-detection regex is vulnerable to catastrophic backtracking.
 * @kind path-problem
 * @id java/reachability/ghsa-78wr-2p64-hpwj
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa78wr2p64hpwjConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(ClassInstanceExpr ctor |
      ctor.getConstructedType().hasQualifiedName("org.apache.commons.io.input", "XmlStreamReader") and
      sink.asExpr() = ctor.getArgument(0)
    )
  }
}

module Ghsa78wr2p64hpwjFlow = TaintTracking::Global<Ghsa78wr2p64hpwjConfig>;

import Ghsa78wr2p64hpwjFlow::PathGraph

from Ghsa78wr2p64hpwjFlow::PathNode source, Ghsa78wr2p64hpwjFlow::PathNode sink
where Ghsa78wr2p64hpwjFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-78wr-2p64-hpwj"
