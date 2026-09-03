/**
 * @name GHSA-6j2q-c73v-97c5 reachability
 * @description NOT CHECKABLE: Spring Cloud Gateway forwarded X-Forwarded-For/Forwarded headers from any client by default, letting an untrusted client spoof its source IP (CVE-2025-41235).
 * @kind problem
 * @id java/reachability/ghsa-6j2q-c73v-97c5
 * @problem.severity warning
 */

import java

from File f
where none()
select f, "GHSA-6j2q-c73v-97c5"
