/**
 * @name GHSA-fghv-69vj-qj49 reachability
 * @description The app builds an HTTP request decoder that accepts a bare LF as the end of a chunk extension line, which can enable request smuggling (CVE-2025-58056).
 * @kind problem
 * @id java/reachability/ghsa-fghv-69vj-qj49
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.codec.http", ["HttpRequestDecoder", "HttpServerCodec"])
select ctor, "GHSA-fghv-69vj-qj49"
