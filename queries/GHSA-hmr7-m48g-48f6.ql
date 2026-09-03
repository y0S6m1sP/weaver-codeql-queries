/**
 * @name GHSA-hmr7-m48g-48f6 reachability
 * @description The app builds an HttpParser, directly or via HttpConnectionFactory, whose Content-Length parsing accepts a leading '+' that stricter servers reject, which can allow HTTP request smuggling (CVE-2023-40167).
 * @kind problem
 * @id java/reachability/ghsa-hmr7-m48g-48f6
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
select ctor, "GHSA-hmr7-m48g-48f6"
