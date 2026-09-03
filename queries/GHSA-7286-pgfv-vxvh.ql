/**
 * @name GHSA-7286-pgfv-vxvh reachability
 * @description NOT CHECKABLE: this is an authorization bypass inside ZooKeeper's own server-to-server SASL quorum peer authentication code, gated by a zoo.cfg setting, with no public API a consuming application calls.
 * @kind problem
 * @id java/reachability/ghsa-7286-pgfv-vxvh
 * @problem.severity warning
 */

import java

from File f
where none()
select f, "GHSA-7286-pgfv-vxvh"
