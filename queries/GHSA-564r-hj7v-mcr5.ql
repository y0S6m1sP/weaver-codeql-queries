/**
 * @name GHSA-564r-hj7v-mcr5 reachability
 * @description Untrusted input reaching SpEL parseExpression can cause a denial of service through a crafted expression (CVE-2023-20861).
 * @kind path-problem
 * @id java/reachability/ghsa-564r-hj7v-mcr5
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa564rhj7vmcr5Config implements DataFlow::ConfigSig {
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

module Ghsa564rhj7vmcr5Flow = TaintTracking::Global<Ghsa564rhj7vmcr5Config>;

import Ghsa564rhj7vmcr5Flow::PathGraph

from Ghsa564rhj7vmcr5Flow::PathNode source, Ghsa564rhj7vmcr5Flow::PathNode sink
where Ghsa564rhj7vmcr5Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-564r-hj7v-mcr5"
