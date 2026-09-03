/**
 * @name GHSA-9vjp-v76f-g363 reachability
 * @description The app builds a SnappyFrameDecoder, which does not limit the size of a decompressed chunk or a buffered skippable chunk, risking memory exhaustion (CVE-2021-37137).
 * @kind problem
 * @id java/reachability/ghsa-9vjp-v76f-g363
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.codec.compression", "SnappyFrameDecoder")
select ctor, "GHSA-9vjp-v76f-g363"
