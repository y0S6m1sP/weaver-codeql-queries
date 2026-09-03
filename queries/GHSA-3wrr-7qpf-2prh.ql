/**
 * @name GHSA-3wrr-7qpf-2prh reachability
 * @description Untrusted data reaches Jackson databind readTree/readValue and the resulting JsonNode is later rendered with toString(); a deeply nested tree can crash the app with a stack overflow (CVE-2026-50193).
 * @kind path-problem
 * @id java/reachability/ghsa-3wrr-7qpf-2prh
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa3wrr7qpf2prhConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isAdditionalFlowStep(DataFlow::Node fromNode, DataFlow::Node toNode) {
    exists(MethodCall call |
      call.getMethod()
          .getDeclaringType()
          .getSourceDeclaration()
          .hasQualifiedName("com.fasterxml.jackson.databind", ["ObjectMapper", "ObjectReader"]) and
      call.getMethod().hasName(["readValue", "readTree"]) and
      fromNode.asExpr() = call.getArgument(0) and
      toNode.asExpr() = call
    )
  }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod().hasName("toString") and
      call.getMethod().getNumberOfParameters() = 0 and
      call.getQualifier()
          .getType()
          .(RefType)
          .getSourceDeclaration()
          .getASourceSupertype*()
          .hasQualifiedName("com.fasterxml.jackson.databind", "JsonNode") and
      sink.asExpr() = call.getQualifier()
    )
  }
}

module Ghsa3wrr7qpf2prhFlow = TaintTracking::Global<Ghsa3wrr7qpf2prhConfig>;

import Ghsa3wrr7qpf2prhFlow::PathGraph

from Ghsa3wrr7qpf2prhFlow::PathNode source, Ghsa3wrr7qpf2prhFlow::PathNode sink
where Ghsa3wrr7qpf2prhFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-3wrr-7qpf-2prh"
