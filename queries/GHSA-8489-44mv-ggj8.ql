/**
 * @name GHSA-8489-44mv-ggj8 reachability
 * @description NOT CHECKABLE: an attacker with write access to the log4j2 config file can add a JDBC Appender whose jndiName is an LDAP/RMI URI, leading to remote code execution (CVE-2021-44832). The whole attack is config file content, not a Java API call.
 * @kind problem
 * @id java/reachability/ghsa-8489-44mv-ggj8
 * @problem.severity warning
 */

import java

from File f
where none()
select f, "GHSA-8489-44mv-ggj8"
