/**
 * @name GHSA-wf66-mphr-4c4r reachability
 * @description NOT CHECKABLE: Kafka's client code logs full request/response objects, including sensitive ones, at DEBUG level. Whether this runs depends only on the logging framework's configured level, not on any Java API call in the app's own source (CVE-2026-33558).
 * @kind problem
 * @id java/reachability/ghsa-wf66-mphr-4c4r
 * @problem.severity warning
 */

import java

from File f
where none()
select f, "GHSA-wf66-mphr-4c4r"
