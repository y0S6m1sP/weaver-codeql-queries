/**
 * @name GHSA-5843-p793-ghmm reachability
 * @description Calling ServerWebExchange.getMultipartData() reads multipart request data through a path that can leave temp files behind when the reactive stream is cancelled, exhausting disk space (CVE-2026-22740).
 * @kind problem
 * @id java/reachability/ghsa-5843-p793-ghmm
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod()
      .getDeclaringType()
      .getSourceDeclaration()
      .hasQualifiedName("org.springframework.web.server", "ServerWebExchange") and
  call.getMethod().hasName("getMultipartData")
select call, "GHSA-5843-p793-ghmm"
