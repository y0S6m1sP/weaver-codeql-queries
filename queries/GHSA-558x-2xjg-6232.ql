/**
 * @name GHSA-558x-2xjg-6232 reachability
 * @description Untrusted input reaching SpEL parseExpression can cause excessive parser recursion, a denial of service (CVE-2022-22950).
 * @kind path-problem
 * @id java/reachability/ghsa-558x-2xjg-6232
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa558x2xjg6232Config implements DataFlow::ConfigSig {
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

module Ghsa558x2xjg6232Flow = TaintTracking::Global<Ghsa558x2xjg6232Config>;

import Ghsa558x2xjg6232Flow::PathGraph

from Ghsa558x2xjg6232Flow::PathNode source, Ghsa558x2xjg6232Flow::PathNode sink
where Ghsa558x2xjg6232Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-558x-2xjg-6232"
