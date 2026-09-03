/**
 * @name GHSA-qw69-rqj8-6qw8 reachability
 * @description The app enables multipart parsing (getParts(), getParameter() on a servlet request, or @MultipartConfig), which buffers filename-less form fields fully in memory with no size limit, allowing an OutOfMemoryError (CVE-2023-26048).
 * @kind problem
 * @id java/reachability/ghsa-qw69-rqj8-6qw8
 * @problem.severity warning
 */

import java

from Element el
where
  exists(MethodCall call |
    call.getMethod().hasName("getParts") and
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
    ) and
    el = call
  )
  or
  exists(MethodCall call |
    call.getMethod().hasName("getParameter") and
    (
      call.getQualifier()
          .getType()
          .(RefType)
          .getAnAncestor()
          .hasQualifiedName("javax.servlet.http", "HttpServletRequest") or
      call.getQualifier()
          .getType()
          .(RefType)
          .getAnAncestor()
          .hasQualifiedName("jakarta.servlet.http", "HttpServletRequest")
    ) and
    el = call
  )
  or
  exists(Class c |
    (
      c.hasAnnotation("javax.servlet.annotation", "MultipartConfig") or
      c.hasAnnotation("jakarta.servlet.annotation", "MultipartConfig")
    ) and
    el = c
  )
select el, "GHSA-qw69-rqj8-6qw8"
