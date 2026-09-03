/**
 * @name GHSA-g8m5-722r-8whq reachability
 * @description The app builds a ThreadLimitHandler, whose per-IP tracking map uses non-atomic bookkeeping that can leak entries under concurrent requests, causing unbounded memory growth (CVE-2024-8184).
 * @kind problem
 * @id java/reachability/ghsa-g8m5-722r-8whq
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("org.eclipse.jetty.server.handler", "ThreadLimitHandler")
select ctor, "GHSA-g8m5-722r-8whq"
