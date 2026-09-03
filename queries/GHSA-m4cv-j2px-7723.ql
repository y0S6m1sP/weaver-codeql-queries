/**
 * @name GHSA-m4cv-j2px-7723 reachability
 * @description The app builds an HTTP request decoder whose chunk-size parsing can silently overflow a Java int, desynchronizing where a chunk and request end (CVE-2026-42580).
 * @kind problem
 * @id java/reachability/ghsa-m4cv-j2px-7723
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.codec.http", ["HttpRequestDecoder", "HttpServerCodec"])
select ctor, "GHSA-m4cv-j2px-7723"
