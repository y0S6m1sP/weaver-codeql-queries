/**
 * @name GHSA-cx7f-g6mp-7hqm reachability
 * @description Calling RouterFunctions.resources() with a FileSystemResource location serves static resources through a path-decoding function that can be bypassed for path traversal (CVE-2024-38816).
 * @kind problem
 * @id java/reachability/ghsa-cx7f-g6mp-7hqm
 * @problem.severity warning
 */

import java

from MethodCall call
where
  (
    call.getMethod()
        .getDeclaringType()
        .getSourceDeclaration()
        .hasQualifiedName("org.springframework.web.reactive.function.server", "RouterFunctions")
    or
    call.getMethod()
        .getDeclaringType()
        .getSourceDeclaration()
        .hasQualifiedName("org.springframework.web.servlet.function", "RouterFunctions")
  ) and
  call.getMethod().hasName("resources") and
  call.getArgument(1)
      .getType()
      .(RefType)
      .getSourceDeclaration()
      .getASourceSupertype*()
      .hasQualifiedName("org.springframework.core.io", "FileSystemResource")
select call, "GHSA-cx7f-g6mp-7hqm"
