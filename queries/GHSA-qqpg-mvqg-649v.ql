/**
 * @name GHSA-qqpg-mvqg-649v reachability
 * @description NOT CHECKABLE: a crafted logback.xml can make logback instantiate a class already on the app's classpath (CVE-2026-1225). The whole attack is config file content, not a Java API call.
 * @kind problem
 * @id java/reachability/ghsa-qqpg-mvqg-649v
 * @problem.severity warning
 */

import java

from File f
where none()
select f, "GHSA-qqpg-mvqg-649v"
