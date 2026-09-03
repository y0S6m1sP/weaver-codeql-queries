/**
 * @name GHSA-38f8-5428-x5cv reachability
 * @description The app builds an HTTP request decoder that treats a malformed "Transfer-Encoding: chunked, identity" header as chunked, which can enable request smuggling (CVE-2026-42585).
 * @kind problem
 * @id java/reachability/ghsa-38f8-5428-x5cv
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.codec.http", ["HttpRequestDecoder", "HttpServerCodec"])
select ctor, "GHSA-38f8-5428-x5cv"
