/**
 * @name GHSA-h2qv-fj59-j46j reachability
 * @description The app builds an HAProxy protocol decoder that accepts TLV data. Nested SSL TLVs can leave inner retained buffer slices unreleased, leaking memory on every such connection (CVE-2026-48059).
 * @kind problem
 * @id java/reachability/ghsa-h2qv-fj59-j46j
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.codec.haproxy", "HAProxyMessageDecoder") and
  not ctor.getArgument(0).(IntegerLiteral).getIntValue() = 0
select ctor, "GHSA-h2qv-fj59-j46j"
