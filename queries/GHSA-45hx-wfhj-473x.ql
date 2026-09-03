/**
 * @name GHSA-45hx-wfhj-473x reachability
 * @description Detects code that starts the H2 web console, which is the surface CVE-2022-23221's remote JDBC URL attack needs to be reachable.
 * @kind problem
 * @id java/reachability/ghsa-45hx-wfhj-473x
 * @problem.severity warning
 */

import java

from Expr element
where
  exists(MethodCall call |
    call.getMethod().getDeclaringType().hasQualifiedName("org.h2.tools", "Server") and
    call.getMethod().hasName(["createWebServer", "startWebServer"]) and
    element = call
  )
  or
  exists(MethodCall call |
    call.getMethod()
        .getDeclaringType()
        .getSourceDeclaration()
        .hasQualifiedName("org.h2.server.web", "WebServlet") and
    call.getMethod().hasName(["init", "doGet", "doPost"]) and
    element = call
  )
  or
  exists(ClassInstanceExpr ctor |
    ctor.getConstructedType()
        .getSourceDeclaration()
        .hasQualifiedName("org.h2.server.web", "WebServlet") and
    element = ctor
  )
select element, "GHSA-45hx-wfhj-473x"
