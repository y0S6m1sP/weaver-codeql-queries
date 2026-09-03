/**
 * @name GHSA-rgv9-q543-rqg4 reachability
 * @description The code enables UNWRAP_SINGLE_VALUE_ARRAYS and untrusted data reaches Jackson databind readValue/readTree; a deeply nested chain of single-element arrays can then crash the app with a stack overflow (CVE-2022-42004).
 * @kind path-problem
 * @id java/reachability/ghsa-rgv9-q543-rqg4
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

module Ghsargv9q543rqg4Config implements DataFlow::ConfigSig {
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

module Ghsargv9q543rqg4Flow = TaintTracking::Global<Ghsargv9q543rqg4Config>;

import Ghsargv9q543rqg4Flow::PathGraph

from Ghsargv9q543rqg4Flow::PathNode source, Ghsargv9q543rqg4Flow::PathNode sink
where Ghsargv9q543rqg4Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-rgv9-q543-rqg4"
