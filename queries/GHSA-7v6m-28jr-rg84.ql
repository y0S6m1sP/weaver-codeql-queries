/**
 * @name GHSA-7v6m-28jr-rg84 reachability
 * @description Flags untrusted data flowing into ConstraintValidatorContext.buildConstraintViolationWithTemplate, where it can be interpreted as an EL expression.
 * @kind path-problem
 * @id java/reachability/ghsa-7v6m-28jr-rg84
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa7v6m28jrrg84Config implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      (
        call.getMethod()
            .getDeclaringType()
            .hasQualifiedName("javax.validation", "ConstraintValidatorContext")
        or
        call.getMethod()
            .getDeclaringType()
            .hasQualifiedName("jakarta.validation", "ConstraintValidatorContext")
      ) and
      call.getMethod().hasName("buildConstraintViolationWithTemplate") and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsa7v6m28jrrg84Flow = TaintTracking::Global<Ghsa7v6m28jrrg84Config>;

import Ghsa7v6m28jrrg84Flow::PathGraph

from Ghsa7v6m28jrrg84Flow::PathNode source, Ghsa7v6m28jrrg84Flow::PathNode sink
where Ghsa7v6m28jrrg84Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-7v6m-28jr-rg84"
