/**
 * @name GHSA-v6x2-4q87-rf82 reachability
 * @description NOT CHECKABLE: the stored XSS is in skywalking-booster-ui, a separate frontend project built to static JS/HTML/CSS files, not in apm-webapp's Java source.
 * @kind problem
 * @id java/reachability/ghsa-v6x2-4q87-rf82
 * @problem.severity warning
 */

import java

from File f
where none()
select f, "GHSA-v6x2-4q87-rf82"
