/**
 * @name GHSA-q24v-hpg3-v3jp reachability
 * @description The app enables HttpServer's built-in Micrometer metrics integration, whose per-connection-pool metrics can grow without bound under crafted requests (CVE-2023-34054).
 * @kind problem
 * @id java/reachability/ghsa-q24v-hpg3-v3jp
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod()
      .getDeclaringType()
      .getSourceDeclaration()
      .hasQualifiedName("reactor.netty.http.server", "HttpServer") and
  call.getMethod().hasName("metrics")
select call, "GHSA-q24v-hpg3-v3jp"
