/**
 * @name GHSA-3p8m-j85q-pgmj reachability
 * @description The app builds a decompressing decoder that buffers an unbounded number of output buffers per chunk, which can allow unbounded memory allocation regardless of any per-buffer size cap (CVE-2025-58057).
 * @kind problem
 * @id java/reachability/ghsa-3p8m-j85q-pgmj
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.codec.compression",
        ["BrotliDecoder", "JZlibDecoder", "JdkZlibDecoder", "ZstdDecoder"])
select ctor, "GHSA-3p8m-j85q-pgmj"
