/**
 * @name GHSA-v6w3-2prq-h95f reachability
 * @description Untrusted data reaches an EL expression string being parsed, and a backslash before a $ or # delimiter is not excluded correctly, letting malformed expression text be evaluated (CVE-2021-28170).
 * @kind path-problem
 * @id java/reachability/ghsa-v6w3-2prq-h95f
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsav6w32prqh95fConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod().getDeclaringType().hasQualifiedName("javax.el", "ExpressionFactory") and
      call.getMethod().hasName("createValueExpression") and
      call.getNumArgument() = 3 and
      sink.asExpr() = call.getArgument(1)
    )
    or
    exists(MethodCall call |
      call.getMethod().getDeclaringType().hasQualifiedName("javax.el", "ExpressionFactory") and
      call.getMethod().hasName("createMethodExpression") and
      sink.asExpr() = call.getArgument(1)
    )
    or
    exists(MethodCall call |
      call.getMethod().getDeclaringType().hasQualifiedName("javax.el", "ELProcessor") and
      call.getMethod().hasName("eval") and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsav6w32prqh95fFlow = TaintTracking::Global<Ghsav6w32prqh95fConfig>;

import Ghsav6w32prqh95fFlow::PathGraph

from Ghsav6w32prqh95fFlow::PathNode source, Ghsav6w32prqh95fFlow::PathNode sink
where Ghsav6w32prqh95fFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-v6w3-2prq-h95f"
