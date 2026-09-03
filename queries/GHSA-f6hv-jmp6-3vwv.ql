/**
 * @name GHSA-f6hv-jmp6-3vwv reachability
 * @description The app builds a decompressing handler whose maxAllocation cap is silently ignored for br, zstd, and snappy content encodings, which can allow unbounded memory allocation (CVE-2026-42587).
 * @kind problem
 * @id java/reachability/ghsa-f6hv-jmp6-3vwv
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.codec.http", "HttpContentDecompressor")
  or
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.codec.http2", "DelegatingDecompressorFrameListener")
select ctor, "GHSA-f6hv-jmp6-3vwv"
