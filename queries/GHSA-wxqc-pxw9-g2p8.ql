/**
 * @name GHSA-wxqc-pxw9-g2p8 reachability
 * @description Untrusted input reaching SpEL parseExpression can cause resource exhaustion through an overly long expression string (CVE-2023-20863).
 * @kind path-problem
 * @id java/reachability/ghsa-wxqc-pxw9-g2p8
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsawxqcpxw9g2p8Config implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod().hasName("parseExpression") and
      call.getMethod()
          .getDeclaringType()
          .getAnAncestor()
          .hasQualifiedName("org.springframework.expression", "ExpressionParser") and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsawxqcpxw9g2p8Flow = TaintTracking::Global<Ghsawxqcpxw9g2p8Config>;

import Ghsawxqcpxw9g2p8Flow::PathGraph

from Ghsawxqcpxw9g2p8Flow::PathNode source, Ghsawxqcpxw9g2p8Flow::PathNode sink
where Ghsawxqcpxw9g2p8Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-wxqc-pxw9-g2p8"
