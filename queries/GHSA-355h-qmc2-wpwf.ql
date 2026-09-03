/**
 * @name GHSA-355h-qmc2-wpwf reachability
 * @description The app builds an HttpParser, directly or via HttpConnectionFactory, whose chunk-extension parsing stops at a bare LF even inside a quoted string, which can allow HTTP request smuggling (CVE-2026-2332).
 * @kind problem
 * @id java/reachability/ghsa-355h-qmc2-wpwf
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("org.eclipse.jetty.http", "HttpParser") or
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("org.eclipse.jetty.server", "HttpConnectionFactory")
select ctor, "GHSA-355h-qmc2-wpwf"
