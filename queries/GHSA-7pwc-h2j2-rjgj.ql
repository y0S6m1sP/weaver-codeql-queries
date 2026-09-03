/**
 * @name GHSA-7pwc-h2j2-rjgj reachability
 * @description The app calls TSSLTransportFactory.getClientSocket, which never checks that the server's TLS certificate matches the hostname being connected to (CVE-2026-43869).
 * @kind problem
 * @id java/reachability/ghsa-7pwc-h2j2-rjgj
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod()
      .getDeclaringType()
      .hasQualifiedName("org.apache.thrift.transport", "TSSLTransportFactory") and
  call.getMethod().hasName("getClientSocket")
select call, "GHSA-7pwc-h2j2-rjgj"
