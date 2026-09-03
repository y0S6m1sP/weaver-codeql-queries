/**
 * @name GHSA-xq3w-v528-46rv reachability
 * @description NOT CHECKABLE: PlatformDependent's static initializer reads /etc/os-release with no application-callable API, so a huge file at that path can cause an OutOfMemoryError with no source/sink pair to check (CVE-2024-47535).
 * @kind problem
 * @id java/reachability/ghsa-xq3w-v528-46rv
 * @problem.severity warning
 */

import java

from File f
where none()
select f, "GHSA-xq3w-v528-46rv"
