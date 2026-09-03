/**
 * @name GHSA-grg4-wf29-r9vv reachability
 * @description The app builds a Bzip2Decoder, which has no way to limit the decompressed output size, so a crafted input can trigger an out-of-memory error (CVE-2021-37136).
 * @kind problem
 * @id java/reachability/ghsa-grg4-wf29-r9vv
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.codec.compression", "Bzip2Decoder")
select ctor, "GHSA-grg4-wf29-r9vv"
