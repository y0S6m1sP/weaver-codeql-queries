/**
 * @name GHSA-xmv7-r254-6q78 reachability
 * @description The app builds Netty's DNS resolver, which reuses transaction IDs from a predictable PRNG and defaults to a single static source port, making cache poisoning practical (CVE-2026-45673).
 * @kind problem
 * @id java/reachability/ghsa-xmv7-r254-6q78
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod()
      .getDeclaringType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.resolver.dns", "DnsNameResolverBuilder") and
  call.getMethod().hasName("build")
select call, "GHSA-xmv7-r254-6q78"
