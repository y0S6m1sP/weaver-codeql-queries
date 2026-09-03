/**
 * @name GHSA-269g-pwp5-87pp reachability
 * @description The test uses JUnit's TemporaryFolder rule, which before the fix creates its directory with the OS/umask default permissions, typically world-readable (CVE-2020-15250).
 * @kind problem
 * @id java/reachability/ghsa-269g-pwp5-87pp
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where ctor.getConstructedType().hasQualifiedName("org.junit.rules", "TemporaryFolder")
select ctor, "GHSA-269g-pwp5-87pp"
