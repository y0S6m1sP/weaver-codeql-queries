/**
 * @name GHSA-7g45-4rm6-3mm3 reachability
 * @description Flags construction of Guava's FileBackedOutputStream, whose backing file is created with insecure, world-readable permissions.
 * @kind problem
 * @id java/reachability/ghsa-7g45-4rm6-3mm3
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where ctor.getConstructedType().hasQualifiedName("com.google.common.io", "FileBackedOutputStream")
select ctor, "GHSA-7g45-4rm6-3mm3"
