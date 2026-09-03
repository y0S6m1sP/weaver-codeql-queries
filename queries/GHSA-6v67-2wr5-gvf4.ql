/**
 * @name GHSA-6v67-2wr5-gvf4 reachability
 * @description NOT CHECKABLE: a crafted logback.xml with a bad DOCTYPE declaration can make the app send a network request to an attacker-chosen address while the config is being parsed (CVE-2024-12801). The whole attack is config file content, not a Java API call.
 * @kind problem
 * @id java/reachability/ghsa-6v67-2wr5-gvf4
 * @problem.severity warning
 */

import java

from File f
where none()
select f, "GHSA-6v67-2wr5-gvf4"
