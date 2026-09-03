/**
 * @name GHSA-cc37-9q2j-3hfv reachability
 * @description The app builds an HAProxy protocol decoder that accepts TLV data. A malformed SSL TLV can throw an uncaught IndexOutOfBoundsException and leak a pooled buffer reference (CVE-2026-44893).
 * @kind problem
 * @id java/reachability/ghsa-cc37-9q2j-3hfv
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.codec.haproxy", "HAProxyMessageDecoder") and
  not ctor.getArgument(0).(IntegerLiteral).getIntValue() = 0
select ctor, "GHSA-cc37-9q2j-3hfv"
