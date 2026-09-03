/**
 * @name GHSA-pr98-23f8-jwxv reachability
 * @description Untrusted data reaches JaninoEventEvaluator.setExpression(). Janino compiles and runs this string as Java code (CVE-2024-12798).
 * @kind path-problem
 * @id java/reachability/ghsa-pr98-23f8-jwxv
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsapr9823f8jwxvConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod().hasName("setExpression") and
      call.getMethod()
          .getDeclaringType()
          .getSourceDeclaration()
          .hasQualifiedName("ch.qos.logback.core.boolex", "JaninoEventEvaluatorBase") and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsapr9823f8jwxvFlow = TaintTracking::Global<Ghsapr9823f8jwxvConfig>;

import Ghsapr9823f8jwxvFlow::PathGraph

from Ghsapr9823f8jwxvFlow::PathNode source, Ghsapr9823f8jwxvFlow::PathNode sink
where Ghsapr9823f8jwxvFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-pr98-23f8-jwxv"
