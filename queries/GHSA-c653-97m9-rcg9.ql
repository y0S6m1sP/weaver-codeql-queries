/**
 * @name GHSA-c653-97m9-rcg9 reachability
 * @description The app passes a plain X509TrustManager (not an X509ExtendedTrustManager) into SslContextBuilder.trustManager(), which silently disables hostname verification (CVE-2026-50010).
 * @kind problem
 * @id java/reachability/ghsa-c653-97m9-rcg9
 * @problem.severity warning
 */

import java

from MethodCall call, RefType argType
where
  call.getMethod()
      .getDeclaringType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.ssl", "SslContextBuilder") and
  call.getMethod().hasName("trustManager") and
  call.getNumArgument() = 1 and
  argType = call.getArgument(0).getType() and
  argType.getAnAncestor().hasQualifiedName("javax.net.ssl", "X509TrustManager") and
  not argType.getAnAncestor().hasQualifiedName("javax.net.ssl", "X509ExtendedTrustManager")
select call, "GHSA-c653-97m9-rcg9"
