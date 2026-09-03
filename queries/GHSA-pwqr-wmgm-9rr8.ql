/**
 * @name GHSA-pwqr-wmgm-9rr8 reachability
 * @description The app builds an HTTP request decoder that stops parsing a chunk extension's quoted-string value at a bare CRLF instead of rejecting the request, enabling request smuggling (CVE-2026-33870).
 * @kind problem
 * @id java/reachability/ghsa-pwqr-wmgm-9rr8
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.codec.http", ["HttpRequestDecoder", "HttpServerCodec"])
select ctor, "GHSA-pwqr-wmgm-9rr8"
