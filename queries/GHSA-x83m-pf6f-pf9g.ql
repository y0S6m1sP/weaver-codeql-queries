/**
 * @name GHSA-x83m-pf6f-pf9g reachability
 * @description Flags use of the @SafeHtml annotation, whose HTML sanitizer can be bypassed in vulnerable Hibernate Validator versions.
 * @kind problem
 * @id java/reachability/ghsa-x83m-pf6f-pf9g
 * @problem.severity warning
 */

import java

from Annotation a
where a.getType().hasQualifiedName("org.hibernate.validator.constraints", "SafeHtml")
select a, "GHSA-x83m-pf6f-pf9g"
