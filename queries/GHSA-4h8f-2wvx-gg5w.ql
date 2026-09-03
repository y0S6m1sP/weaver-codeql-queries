/**
 * @name GHSA-4h8f-2wvx-gg5w reachability
 * @description The app constructs BouncyCastleJsseProvider to register BC as the active TLS provider. When endpoint identification is enabled and a socket is created without an explicit hostname (the normal HttpsURLConnection case), hostname verification can run against a DNS-resolved IP address instead, opening the door to DNS poisoning (CVE-2024-34447).
 * @kind problem
 * @id java/reachability/ghsa-4h8f-2wvx-gg5w
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("org.bouncycastle.jsse.provider", "BouncyCastleJsseProvider")
select ctor, "GHSA-4h8f-2wvx-gg5w"
