/**
 * @name GHSA-57rv-r2g8-2cj3 reachability
 * @description The app builds an HttpClientCodec, whose request/response pairing can desynchronize when a pipelined HEAD request is followed by a 1xx response (CVE-2026-42584).
 * @kind problem
 * @id java/reachability/ghsa-57rv-r2g8-2cj3
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.codec.http", "HttpClientCodec")
select ctor, "GHSA-57rv-r2g8-2cj3"
