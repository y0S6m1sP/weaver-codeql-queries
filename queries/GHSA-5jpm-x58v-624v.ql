/**
 * @name GHSA-5jpm-x58v-624v reachability
 * @description The app builds an HttpPostRequestDecoder, which has no limit on how many form fields or bytes it buffers in memory (CVE-2024-29025).
 * @kind problem
 * @id java/reachability/ghsa-5jpm-x58v-624v
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.codec.http.multipart", "HttpPostRequestDecoder")
select ctor, "GHSA-5jpm-x58v-624v"
