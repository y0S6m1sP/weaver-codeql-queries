/**
 * @name GHSA-676x-f7gg-47vc reachability
 * @description The app builds Netty's DNS resolver, which caches CNAME records from a response's ANSWER section without checking they come from a server that is allowed to answer for that name, allowing DNS cache poisoning (CVE-2026-45674).
 * @kind problem
 * @id java/reachability/ghsa-676x-f7gg-47vc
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
select call, "GHSA-676x-f7gg-47vc"
