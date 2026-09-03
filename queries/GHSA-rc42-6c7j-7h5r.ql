/**
 * @name GHSA-rc42-6c7j-7h5r reachability
 * @description A call to EndpointRequest.to(...) builds a request matcher that can match the literal path /null instead of doing nothing, if the endpoint it points to is disabled or not exposed (CVE-2025-22235).
 * @kind problem
 * @id java/reachability/ghsa-rc42-6c7j-7h5r
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod().hasName("to") and
  (
    call.getMethod()
        .getDeclaringType()
        .getSourceDeclaration()
        .hasQualifiedName("org.springframework.boot.actuate.autoconfigure.security.servlet",
          "EndpointRequest")
    or
    call.getMethod()
        .getDeclaringType()
        .getSourceDeclaration()
        .hasQualifiedName("org.springframework.boot.actuate.autoconfigure.security.reactive",
          "EndpointRequest")
  )
select call, "GHSA-rc42-6c7j-7h5r"
