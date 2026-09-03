/**
 * @name GHSA-hvcg-qmg6-jm4c reachability
 * @description The app builds an HTTP request decoder that silently skips leading control characters before the first request line, which can confuse request boundaries (CVE-2026-50020).
 * @kind problem
 * @id java/reachability/ghsa-hvcg-qmg6-jm4c
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.codec.http", ["HttpRequestDecoder", "HttpServerCodec"])
select ctor, "GHSA-hvcg-qmg6-jm4c"
