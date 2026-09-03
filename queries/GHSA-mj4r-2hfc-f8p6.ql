/**
 * @name GHSA-mj4r-2hfc-f8p6 reachability
 * @description The app builds an Lz4FrameDecoder, which trusts an attacker-controlled decompressed length field and allocates up to 32MB per frame with no configurable cap, risking memory exhaustion (CVE-2026-42583).
 * @kind problem
 * @id java/reachability/ghsa-mj4r-2hfc-f8p6
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.codec.compression", "Lz4FrameDecoder")
select ctor, "GHSA-mj4r-2hfc-f8p6"
