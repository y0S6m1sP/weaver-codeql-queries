/**
 * @name GHSA-668q-qrv7-99fm reachability
 * @description NOT CHECKABLE: an attacker with write access to logback.xml can add a JNDI/LDAP lookup that runs remote code (CVE-2021-42550). The whole attack is config file content, not a Java API call.
 * @kind problem
 * @id java/reachability/ghsa-668q-qrv7-99fm
 * @problem.severity warning
 */

import java

from File f
where none()
select f, "GHSA-668q-qrv7-99fm"
