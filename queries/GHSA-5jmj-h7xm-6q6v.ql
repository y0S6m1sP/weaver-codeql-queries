/**
 * @name GHSA-5jmj-h7xm-6q6v reachability
 * @description Untrusted data reaches Jackson databind readValue/readTree, where a case-insensitive property matching bug can restore a property meant to be ignored (CVE-2026-54515).
 * @kind path-problem
 * @id java/reachability/ghsa-5jmj-h7xm-6q6v
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa5jmjh7xm6q6vConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod()
          .getDeclaringType()
          .getSourceDeclaration()
          .hasQualifiedName("com.fasterxml.jackson.databind", ["ObjectMapper", "ObjectReader"]) and
      call.getMethod().hasName(["readValue", "readTree"]) and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsa5jmjh7xm6q6vFlow = TaintTracking::Global<Ghsa5jmjh7xm6q6vConfig>;

import Ghsa5jmjh7xm6q6vFlow::PathGraph

from Ghsa5jmjh7xm6q6vFlow::PathNode source, Ghsa5jmjh7xm6q6vFlow::PathNode sink
where Ghsa5jmjh7xm6q6vFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-5jmj-h7xm-6q6v"
