/**
 * @name GHSA-x4gw-5cx5-pgmh reachability
 * @description The app builds a SniHandler with no client-hello length limit, so a few bytes of a crafted ClientHello can force a large heap allocation that is retained until the channel closes (CVE-2026-45416).
 * @kind problem
 * @id java/reachability/ghsa-x4gw-5cx5-pgmh
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.ssl", "SniHandler") and
  (
    ctor.getNumArgument() < 3
    or
    ctor.getArgument(1).(IntegerLiteral).getIntValue() = 0
  )
select ctor, "GHSA-x4gw-5cx5-pgmh"
