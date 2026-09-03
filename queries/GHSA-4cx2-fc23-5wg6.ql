/**
 * @name GHSA-4cx2-fc23-5wg6 reachability
 * @description A CertPath built from untrusted certificate bytes reaches Bouncy Castle's PKIXCertPathReviewer. Before the fix, a crafted certificate chain with an oversized Subject Alternative Name extension can make the reviewer allocate excessive memory, a denial-of-service (CVE-2025-8916).
 * @kind path-problem
 * @id java/reachability/ghsa-4cx2-fc23-5wg6
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa4cx2fc235wg6Config implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isAdditionalFlowStep(DataFlow::Node fromNode, DataFlow::Node toNode) {
    exists(MethodCall call |
      call.getMethod()
          .getDeclaringType()
          .hasQualifiedName("java.security.cert", "CertificateFactory") and
      call.getMethod().hasName("generateCertPath") and
      fromNode.asExpr() = call.getArgument(0) and
      toNode.asExpr() = call
    )
  }

  predicate isSink(DataFlow::Node sink) {
    exists(ClassInstanceExpr ctor |
      (
        ctor.getConstructedType()
            .getSourceDeclaration()
            .hasQualifiedName("org.bouncycastle.pkix.jcajce", "PKIXCertPathReviewer")
        or
        ctor.getConstructedType()
            .getSourceDeclaration()
            .hasQualifiedName("org.bouncycastle.x509", "PKIXCertPathReviewer")
      ) and
      sink.asExpr() = ctor.getArgument(0)
    )
    or
    exists(MethodCall call |
      (
        call.getMethod()
            .getDeclaringType()
            .hasQualifiedName("org.bouncycastle.pkix.jcajce", "PKIXCertPathReviewer")
        or
        call.getMethod()
            .getDeclaringType()
            .hasQualifiedName("org.bouncycastle.x509", "PKIXCertPathReviewer")
      ) and
      call.getMethod().hasName("init") and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsa4cx2fc235wg6Flow = TaintTracking::Global<Ghsa4cx2fc235wg6Config>;

import Ghsa4cx2fc235wg6Flow::PathGraph

from Ghsa4cx2fc235wg6Flow::PathNode source, Ghsa4cx2fc235wg6Flow::PathNode sink
where Ghsa4cx2fc235wg6Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-4cx2-fc23-5wg6"
