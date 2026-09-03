/**
 * @name GHSA-xf96-w227-r7c4 reachability
 * @description NOT CHECKABLE: WebMvcAutoConfiguration's welcome page handler returned a plain 404 for unsatisfiable requests to /, which a caching reverse proxy could abuse for a denial-of-service style caching attack (CVE-2023-20883).
 * @kind problem
 * @id java/reachability/ghsa-xf96-w227-r7c4
 * @problem.severity warning
 */

import java

from File f
where none()
select f, "GHSA-xf96-w227-r7c4"
