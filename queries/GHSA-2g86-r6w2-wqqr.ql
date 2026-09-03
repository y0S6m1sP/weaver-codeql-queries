/**
 * @name GHSA-2g86-r6w2-wqqr reachability
 * @description NOT CHECKABLE: hard-coded default JWT signing secret in the Nacos server console (nacos-core), not reachable through any nacos-client API.
 * @kind problem
 * @id java/reachability/ghsa-2g86-r6w2-wqqr
 * @problem.severity warning
 */

import java

from File f
where none()
select f, "GHSA-2g86-r6w2-wqqr"
