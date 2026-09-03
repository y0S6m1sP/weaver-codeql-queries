/**
 * @name GHSA-6p4f-wcwh-5vvm reachability
 * @description Configuring static resource serving from the file system uses FileSystemResource.isReadable(), whose canRead() check can be slow on crafted Windows paths, causing denial of service (CVE-2026-22745).
 * @kind problem
 * @id java/reachability/ghsa-6p4f-wcwh-5vvm
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod()
      .getDeclaringType()
      .getSourceDeclaration()
      .hasQualifiedName("org.springframework.web.servlet.config.annotation",
        ["ResourceHandlerRegistry", "ResourceHandlerRegistration"]) and
  call.getMethod().hasName(["addResourceHandler", "addResourceLocations"])
  or
  call.getMethod()
      .getDeclaringType()
      .getSourceDeclaration()
      .hasQualifiedName("org.springframework.web.reactive.config",
        ["ResourceHandlerRegistry", "ResourceHandlerRegistration"]) and
  call.getMethod().hasName(["addResourceHandler", "addResourceLocations"])
  or
  call.getMethod()
      .getDeclaringType()
      .getSourceDeclaration()
      .hasQualifiedName("org.springframework.web.servlet.function", "RouterFunctions") and
  call.getMethod().hasName("resources")
  or
  call.getMethod()
      .getDeclaringType()
      .getSourceDeclaration()
      .hasQualifiedName("org.springframework.web.reactive.function.server", "RouterFunctions") and
  call.getMethod().hasName("resources")
select call, "GHSA-6p4f-wcwh-5vvm"
