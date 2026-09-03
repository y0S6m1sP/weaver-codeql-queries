/**
 * @name GHSA-mgvc-8q2h-5pgc reachability
 * @description NOT CHECKABLE: CloudFoundry actuator handler mappings only handled known actuator endpoints under /cloudfoundryapplication, letting other requests under that prefix fall through to an unauthenticated request matcher (CVE-2026-22733).
 * @kind problem
 * @id java/reachability/ghsa-mgvc-8q2h-5pgc
 * @problem.severity warning
 */

import java

from File f
where none()
select f, "GHSA-mgvc-8q2h-5pgc"
