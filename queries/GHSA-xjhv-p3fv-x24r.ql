/**
 * @name GHSA-xjhv-p3fv-x24r reachability
 * @description The app configures HttpServerRoutes to serve a directory of static files, a routing feature vulnerable to path traversal before the fix (CVE-2023-34062).
 * @kind problem
 * @id java/reachability/ghsa-xjhv-p3fv-x24r
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod()
      .getDeclaringType()
      .getSourceDeclaration()
      .hasQualifiedName("reactor.netty.http.server", "HttpServerRoutes") and
  call.getMethod().hasName("directory")
select call, "GHSA-xjhv-p3fv-x24r"
