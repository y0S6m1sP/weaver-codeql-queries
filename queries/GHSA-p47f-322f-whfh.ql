/**
 * @name GHSA-p47f-322f-whfh reachability
 * @description The app builds a logback SimpleSocketServer or SimpleSSLSocketServer. Its deserialization guard misses some java.lang/java.util classes (CVE-2026-9828).
 * @kind problem
 * @id java/reachability/ghsa-p47f-322f-whfh
 * @problem.severity warning
 */

import java

private predicate isLogbackSocketServerType(RefType t) {
  t.hasQualifiedName("ch.qos.logback.classic.net", ["SimpleSocketServer", "SimpleSSLSocketServer"])
}

from ClassInstanceExpr ctor
where isLogbackSocketServerType(ctor.getConstructedType())
select ctor, "GHSA-p47f-322f-whfh"
