/**
 * @name GHSA-jjfh-589g-3hjx reachability
 * @description A call to WebMvcTags.method(HttpServletRequest) or WebFluxTags.method(ServerWebExchange) turns the raw HTTP method string into a metric tag value without limiting it, letting an attacker cause unbounded tag cardinality and exhaust memory (CVE-2023-34055).
 * @kind problem
 * @id java/reachability/ghsa-jjfh-589g-3hjx
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod().hasName("method") and
  (
    call.getMethod()
        .getDeclaringType()
        .getSourceDeclaration()
        .hasQualifiedName("org.springframework.boot.actuate.metrics.web.servlet", "WebMvcTags")
    or
    call.getMethod()
        .getDeclaringType()
        .getSourceDeclaration()
        .hasQualifiedName("org.springframework.boot.actuate.metrics.web.reactive.server",
          "WebFluxTags")
  )
select call, "GHSA-jjfh-589g-3hjx"
