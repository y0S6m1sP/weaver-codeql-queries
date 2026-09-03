/**
 * @name GHSA-fx2c-96vj-985v reachability
 * @description The app builds an HAProxy protocol decoder that accepts TLV data. Deeply nested SSL TLVs can drive TLV parsing past the JVM stack limit and throw an uncaught StackOverflowError (CVE-2022-41881).
 * @kind problem
 * @id java/reachability/ghsa-fx2c-96vj-985v
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.codec.haproxy", "HAProxyMessageDecoder") and
  not ctor.getArgument(0).(IntegerLiteral).getIntValue() = 0
select ctor, "GHSA-fx2c-96vj-985v"
