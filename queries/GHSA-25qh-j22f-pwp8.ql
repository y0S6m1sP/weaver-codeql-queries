/**
 * @name GHSA-25qh-j22f-pwp8 reachability
 * @description NOT CHECKABLE: logback.xml's <if> element runs attacker-controlled Janino code at config-load time when Janino and Spring are both on the classpath (CVE-2025-11226). The whole attack is config file content, not a Java API call.
 * @kind problem
 * @id java/reachability/ghsa-25qh-j22f-pwp8
 * @problem.severity warning
 */

import java

from File f
where none()
select f, "GHSA-25qh-j22f-pwp8"
