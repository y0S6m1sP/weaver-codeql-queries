/**
 * @name GHSA-c2gf-v879-257j reachability
 * @description The app builds a DelegatingDecompressorFrameListener, which can leak a ByteBuf when the flow controller throws while decompressing HTTP/2 data frames, risking memory exhaustion (CVE-2026-48043).
 * @kind problem
 * @id java/reachability/ghsa-c2gf-v879-257j
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.codec.http2", "DelegatingDecompressorFrameListener")
select ctor, "GHSA-c2gf-v879-257j"
