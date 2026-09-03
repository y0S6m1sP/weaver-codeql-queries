/**
 * @name GHSA-hr8g-6v94-x4m9 reachability
 * @description Untrusted data reaches X509CertSelector.setSubject/setIssuer. When the resulting selector is used against an LDAP CertStore, Bouncy Castle's LDAP CertStore SPI builds a search filter from that name without escaping it, a blind LDAP injection (CVE-2023-33201).
 * @kind path-problem
 * @id java/reachability/ghsa-hr8g-6v94-x4m9
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsahr8g6v94x4m9Config implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isAdditionalFlowStep(DataFlow::Node fromNode, DataFlow::Node toNode) {
    exists(ClassInstanceExpr ctor |
      ctor.getConstructedType()
          .getSourceDeclaration()
          .hasQualifiedName("javax.security.auth.x500", "X500Principal") and
      fromNode.asExpr() = ctor.getArgument(0) and
      toNode.asExpr() = ctor
    )
  }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod().getDeclaringType().hasQualifiedName("java.security.cert", "X509CertSelector") and
      call.getMethod().hasName(["setSubject", "setIssuer"]) and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsahr8g6v94x4m9Flow = TaintTracking::Global<Ghsahr8g6v94x4m9Config>;

import Ghsahr8g6v94x4m9Flow::PathGraph

from Ghsahr8g6v94x4m9Flow::PathNode source, Ghsahr8g6v94x4m9Flow::PathNode sink
where Ghsahr8g6v94x4m9Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-hr8g-6v94-x4m9"
