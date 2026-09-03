/**
 * @name GHSA-4jrv-ppp4-jm57 reachability
 * @description Untrusted bytes reach a java.io.ObjectInputStream constructor; if the deserialized object graph contains a Gson internal class such as LinkedTreeMap, this can cause a denial of service.
 * @kind path-problem
 * @id java/reachability/ghsa-4jrv-ppp4-jm57
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa4jrvppp4jm57Config implements DataFlow::ConfigSig {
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

module Ghsa4jrvppp4jm57Flow = TaintTracking::Global<Ghsa4jrvppp4jm57Config>;

import Ghsa4jrvppp4jm57Flow::PathGraph

from Ghsa4jrvppp4jm57Flow::PathNode source, Ghsa4jrvppp4jm57Flow::PathNode sink
where Ghsa4jrvppp4jm57Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-4jrv-ppp4-jm57"
