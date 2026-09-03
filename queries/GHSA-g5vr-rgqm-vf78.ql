/**
 * @name GHSA-g5vr-rgqm-vf78 reachability
 * @description Configuring static resource serving through the functional RouterFunctions.resources() style uses a path lookup function that, before the fix, did not re-check decoded paths for "../" sequences, allowing path traversal (CVE-2024-38819).
 * @kind problem
 * @id java/reachability/ghsa-g5vr-rgqm-vf78
 * @problem.severity warning
 */

import java

from MethodCall call
where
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
select call, "GHSA-g5vr-rgqm-vf78"
