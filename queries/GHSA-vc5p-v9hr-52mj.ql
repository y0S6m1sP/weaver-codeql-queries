/**
 * @name GHSA-vc5p-v9hr-52mj reachability
 * @description NOT CHECKABLE: the Socket Appender's SslSocketManager never applies TLS hostname verification, regardless of configuration (CVE-2025-68161). This is a version-only, library-internal bug.
 * @kind problem
 * @id java/reachability/ghsa-vc5p-v9hr-52mj
 * @problem.severity warning
 */

import java

from File f
where none()
select f, "GHSA-vc5p-v9hr-52mj"
