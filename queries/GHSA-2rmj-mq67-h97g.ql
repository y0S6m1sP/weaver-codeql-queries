/**
 * @name GHSA-2rmj-mq67-h97g reachability
 * @description A call to checkNotModified with a String etag argument runs a regex-based header parser that can be slow on crafted input, causing denial of service (CVE-2024-38809).
 * @kind problem
 * @id java/reachability/ghsa-2rmj-mq67-h97g
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod()
      .getDeclaringType()
      .getSourceDeclaration()
      .hasQualifiedName("org.springframework.web.context.request",
        ["WebRequest", "ServletWebRequest"]) and
  call.getMethod().hasName("checkNotModified") and
  call.getMethod().getParameter(0).getType().(RefType).hasQualifiedName("java.lang", "String")
  or
  call.getMethod()
      .getDeclaringType()
      .getSourceDeclaration()
      .hasQualifiedName("org.springframework.web.server", "ServerWebExchange") and
  call.getMethod().hasName("checkNotModified") and
  call.getMethod().getParameter(0).getType().(RefType).hasQualifiedName("java.lang", "String")
select call, "GHSA-2rmj-mq67-h97g"
