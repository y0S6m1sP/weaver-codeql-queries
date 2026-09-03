/**
 * @name GHSA-wjxj-5m7g-mg7q reachability
 * @description A Reader over untrusted PEM data reaches the PEMParser constructor. Before the fix, crafted ASN.1 data inside a PEM block could make PEMParser allocate an unbounded amount of memory, causing an OutOfMemoryError (CVE-2023-33202).
 * @kind path-problem
 * @id java/reachability/ghsa-wjxj-5m7g-mg7q
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsawjxj5m7gmg7qConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(ClassInstanceExpr ctor |
      ctor.getConstructedType()
          .getSourceDeclaration()
          .hasQualifiedName("org.bouncycastle.openssl", "PEMParser") and
      sink.asExpr() = ctor.getArgument(0)
    )
  }
}

module Ghsawjxj5m7gmg7qFlow = TaintTracking::Global<Ghsawjxj5m7gmg7qConfig>;

import Ghsawjxj5m7gmg7qFlow::PathGraph

from Ghsawjxj5m7gmg7qFlow::PathNode source, Ghsawjxj5m7gmg7qFlow::PathNode sink
where Ghsawjxj5m7gmg7qFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-wjxj-5m7g-mg7q"
