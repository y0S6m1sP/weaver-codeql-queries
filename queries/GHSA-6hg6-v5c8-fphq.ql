/**
 * @name GHSA-6hg6-v5c8-fphq reachability
 * @description NOT CHECKABLE: a config-plugin wiring bug silently ignores the verifyHostName setting for SSL appenders, so TLS hostname verification never happens (CVE-2026-34477). This is a version-only, library-internal bug.
 * @kind problem
 * @id java/reachability/ghsa-6hg6-v5c8-fphq
 * @problem.severity warning
 */

import java

from File f
where none()
select f, "GHSA-6hg6-v5c8-fphq"
