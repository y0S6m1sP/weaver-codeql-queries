/**
 * @name GHSA-v435-xc8x-wvr9 reachability
 * @description The app constructs a JceDefaultTlsCredentialedDecryptor, choosing to support RSA key transport as a TLS server through Bouncy Castle. Unwrapping the encrypted pre-master secret has a timing side channel, letting an attacker recover it (the "Marvin Attack", CVE-2024-30171).
 * @kind problem
 * @id java/reachability/ghsa-v435-xc8x-wvr9
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("org.bouncycastle.tls.crypto.impl.jcajce",
        "JceDefaultTlsCredentialedDecryptor")
select ctor, "GHSA-v435-xc8x-wvr9"
