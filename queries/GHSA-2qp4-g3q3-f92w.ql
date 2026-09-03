/**
 * @name GHSA-2qp4-g3q3-f92w reachability
 * @description NOT CHECKABLE: this is a missing dependency-locking feature in the Kotlin Multiplatform Gradle plugin, not a Java API issue.
 * @kind problem
 * @id java/reachability/ghsa-2qp4-g3q3-f92w
 * @problem.severity warning
 */

import java

from File f
where none()
select f, "GHSA-2qp4-g3q3-f92w"
