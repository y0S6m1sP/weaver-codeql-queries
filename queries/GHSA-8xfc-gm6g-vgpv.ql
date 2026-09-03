/**
 * @name GHSA-8xfc-gm6g-vgpv reachability
 * @description Untrusted bytes reach CertificateFactory.generateCertificate/generateCertificates. If Bouncy Castle is the active security provider, a crafted X.509 certificate with an explicit F2m elliptic-curve key and a very large field degree can make it spend excessive CPU time decoding the key, a denial-of-service (CVE-2024-29857).
 * @kind path-problem
 * @id java/reachability/ghsa-8xfc-gm6g-vgpv
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa8xfcgm6gvgpvConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod()
          .getDeclaringType()
          .hasQualifiedName("java.security.cert", "CertificateFactory") and
      call.getMethod().hasName(["generateCertificate", "generateCertificates"]) and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsa8xfcgm6gvgpvFlow = TaintTracking::Global<Ghsa8xfcgm6gvgpvConfig>;

import Ghsa8xfcgm6gvgpvFlow::PathGraph

from Ghsa8xfcgm6gvgpvFlow::PathNode source, Ghsa8xfcgm6gvgpvFlow::PathNode sink
where Ghsa8xfcgm6gvgpvFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-8xfc-gm6g-vgpv"
