/**
 * @name GHSA-5pvg-856g-cp85 reachability
 * @description The app builds Netty's DNS resolver, which accepts an NS record for a domain from a subdomain's own name server without checking that server is allowed to answer for the parent domain, allowing DNS cache poisoning (CVE-2026-47691).
 * @kind problem
 * @id java/reachability/ghsa-5pvg-856g-cp85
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
select call, "GHSA-5pvg-856g-cp85"
