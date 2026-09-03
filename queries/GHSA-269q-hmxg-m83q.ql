/**
 * @name GHSA-269q-hmxg-m83q reachability
 * @description The app builds a DefaultHttpDataFactory that can write data to disk, which writes temp files with unsafe permissions on old JVMs (CVE-2022-24823).
 * @kind problem
 * @id java/reachability/ghsa-269q-hmxg-m83q
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.codec.http.multipart", "DefaultHttpDataFactory") and
  not ctor.getArgument(0).(BooleanLiteral).getBooleanValue() = false
select ctor, "GHSA-269q-hmxg-m83q"
