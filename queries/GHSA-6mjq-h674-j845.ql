/**
 * @name GHSA-6mjq-h674-j845 reachability
 * @description The app builds a SniHandler with no client-hello length limit, so a peer can force a large heap allocation with one crafted handshake (CVE-2023-34462).
 * @kind problem
 * @id java/reachability/ghsa-6mjq-h674-j845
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
select ctor, "GHSA-6mjq-h674-j845"
