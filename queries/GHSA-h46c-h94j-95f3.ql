/**
 * @name GHSA-h46c-h94j-95f3 reachability
 * @description Untrusted data reaches Jackson core JsonFactory.createParser; deeply nested JSON with no depth limit can crash the app with a stack overflow (CVE-2025-52999).
 * @kind path-problem
 * @id java/reachability/ghsa-h46c-h94j-95f3
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsah46ch94j95f3Config implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod()
          .getDeclaringType()
          .getSourceDeclaration()
          .hasQualifiedName("com.fasterxml.jackson.core", "JsonFactory") and
      call.getMethod().hasName("createParser") and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsah46ch94j95f3Flow = TaintTracking::Global<Ghsah46ch94j95f3Config>;

import Ghsah46ch94j95f3Flow::PathGraph

from Ghsah46ch94j95f3Flow::PathNode source, Ghsah46ch94j95f3Flow::PathNode sink
where Ghsah46ch94j95f3Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-h46c-h94j-95f3"
