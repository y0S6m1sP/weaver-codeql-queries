/**
 * @name GHSA-q4rv-gq96-w7c5 reachability
 * @description The app enables GzipHandler request-body inflation with a positive buffer size, whose inflation buffer can be released early and reused across unrelated requests, corrupting or leaking request bodies (CVE-2024-13009).
 * @kind problem
 * @id java/reachability/ghsa-q4rv-gq96-w7c5
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod()
      .getDeclaringType()
      .getSourceDeclaration()
      .hasQualifiedName("org.eclipse.jetty.server.handler.gzip", "GzipHandler") and
  call.getMethod().hasName("setInflateBufferSize") and
  not call.getArgument(0).(CompileTimeConstantExpr).getIntValue() <= 0
select call, "GHSA-q4rv-gq96-w7c5"
