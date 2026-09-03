/**
 * @name GHSA-g5h3-w546-pj7f reachability
 * @description NOT CHECKABLE: CloudFoundryActuatorAutoConfiguration used a hard-coded wildcard path pattern to let requests bypass normal authentication, which could be tricked into matching more than intended (CVE-2023-20873).
 * @kind problem
 * @id java/reachability/ghsa-g5h3-w546-pj7f
 * @problem.severity warning
 */

import java

from File f
where none()
select f, "GHSA-g5h3-w546-pj7f"
