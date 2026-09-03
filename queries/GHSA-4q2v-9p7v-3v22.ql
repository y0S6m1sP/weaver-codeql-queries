/**
 * @name GHSA-4q2v-9p7v-3v22 reachability
 * @description The app enables HttpClient redirect following, which can carry sensitive headers across a mid-redirect HTTP/1.1 to HTTP/2 protocol upgrade to a different host (CVE-2025-22227).
 * @kind problem
 * @id java/reachability/ghsa-4q2v-9p7v-3v22
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod()
      .getDeclaringType()
      .getSourceDeclaration()
      .hasQualifiedName("reactor.netty.http.client", "HttpClient") and
  call.getMethod().hasName("followRedirect")
select call, "GHSA-4q2v-9p7v-3v22"
