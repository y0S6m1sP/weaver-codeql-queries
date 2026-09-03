/**
 * @name GHSA-jmp9-x22r-554x reachability
 * @description NOT CHECKABLE: a security annotation on an overriding method in a generic type hierarchy can silently fail to be detected by Spring's internal annotation scanner, causing the security check not to run.
 * @kind problem
 * @id java/reachability/ghsa-jmp9-x22r-554x
 * @problem.severity warning
 */

import java

from File f
where none()
select f, "GHSA-jmp9-x22r-554x"
