/**
 * @name GHSA-p26g-97m4-6q7c reachability
 * @description The app calls getCookies(), which uses CookieCutter internally. An unterminated quoted cookie value can eat later cookies in the header, exposing them to attacker-controlled parsing (CVE-2023-26049).
 * @kind problem
 * @id java/reachability/ghsa-p26g-97m4-6q7c
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod().hasName("getCookies") and
  (
    call.getMethod()
        .getDeclaringType()
        .getSourceDeclaration()
        .hasQualifiedName("javax.servlet.http", "HttpServletRequest") or
    call.getMethod()
        .getDeclaringType()
        .getSourceDeclaration()
        .hasQualifiedName("jakarta.servlet.http", "HttpServletRequest") or
    call.getMethod()
        .getDeclaringType()
        .getSourceDeclaration()
        .hasQualifiedName("org.eclipse.jetty.server", "Request")
  )
select call, "GHSA-p26g-97m4-6q7c"
