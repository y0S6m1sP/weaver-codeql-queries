/**
 * @name GHSA-jjjh-jjxp-wpff reachability
 * @description The code enables UNWRAP_SINGLE_VALUE_ARRAYS and untrusted data reaches Jackson databind readValue/readTree; deeply wrapped single-element arrays can then crash the app with a stack overflow (CVE-2022-42003).
 * @kind path-problem
 * @id java/reachability/ghsa-jjjh-jjxp-wpff
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

private predicate isUnwrapSingleValueArraysEnableCall(MethodCall call) {
  call.getMethod()
      .getDeclaringType()
      .getSourceDeclaration()
      .hasQualifiedName("com.fasterxml.jackson.databind", ["ObjectMapper", "ObjectReader"]) and
  call.getMethod().hasName(["enable", "with", "withFeatures"]) and
  call.getAnArgument().(FieldAccess).getField().hasName("UNWRAP_SINGLE_VALUE_ARRAYS")
  or
  call.getMethod()
      .getDeclaringType()
      .getSourceDeclaration()
      .hasQualifiedName("com.fasterxml.jackson.databind", "ObjectMapper") and
  call.getMethod().hasName("configure") and
  call.getArgument(0).(FieldAccess).getField().hasName("UNWRAP_SINGLE_VALUE_ARRAYS") and
  call.getArgument(1).(BooleanLiteral).getBooleanValue() = true
}

private predicate isSameConfiguredObjectReachesRead(MethodCall enableCall, MethodCall readCall) {
  isUnwrapSingleValueArraysEnableCall(enableCall) and
  (
    readCall.getQualifier() = enableCall
    or
    DataFlow::localExprFlow(enableCall, readCall.getQualifier())
    or
    exists(Variable v |
      enableCall.getQualifier() = v.getAnAccess() and readCall.getQualifier() = v.getAnAccess()
    )
  )
}

module GhsajjjhjjxpwpffConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall readCall, MethodCall enableCall |
      readCall
          .getMethod()
          .getDeclaringType()
          .getSourceDeclaration()
          .hasQualifiedName("com.fasterxml.jackson.databind", ["ObjectMapper", "ObjectReader"]) and
      readCall.getMethod().hasName(["readValue", "readTree"]) and
      sink.asExpr() = readCall.getArgument(0) and
      isSameConfiguredObjectReachesRead(enableCall, readCall)
    )
  }
}

module GhsajjjhjjxpwpffFlow = TaintTracking::Global<GhsajjjhjjxpwpffConfig>;

import GhsajjjhjjxpwpffFlow::PathGraph

from GhsajjjhjjxpwpffFlow::PathNode source, GhsajjjhjjxpwpffFlow::PathNode sink
where GhsajjjhjjxpwpffFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-jjjh-jjxp-wpff"
