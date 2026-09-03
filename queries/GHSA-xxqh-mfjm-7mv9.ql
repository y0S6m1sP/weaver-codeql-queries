/**
 * @name GHSA-xxqh-mfjm-7mv9 reachability
 * @description The app builds an HTTP request decoder that keeps a conflicting Content-Length header on HTTP/1.0 requests that also declare Transfer-Encoding: chunked, causing disagreement about where the request ends (CVE-2026-42581).
 * @kind problem
 * @id java/reachability/ghsa-xxqh-mfjm-7mv9
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.codec.http", ["HttpRequestDecoder", "HttpServerCodec"])
select ctor, "GHSA-xxqh-mfjm-7mv9"
