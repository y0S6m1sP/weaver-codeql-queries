/**
 * @name GHSA-wg35-8jpf-2xv3 reachability
 * @description Constructing an EncodedResourceResolver can let a request with one Accept-Encoding value poison the shared resource cache for later requests with a different Accept-Encoding value (CVE-2026-22741).
 * @kind problem
 * @id java/reachability/ghsa-wg35-8jpf-2xv3
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("org.springframework.web.servlet.resource", "EncodedResourceResolver")
  or
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("org.springframework.web.reactive.resource", "EncodedResourceResolver")
select ctor, "GHSA-wg35-8jpf-2xv3"
