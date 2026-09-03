/**
 * @name GHSA-cqj8-47ch-rvvq reachability
 * @description Flags calls to Kotlin stdlib's createTempDir/createTempFile helpers, which create files and directories with insecure, world-readable permissions.
 * @kind problem
 * @id java/reachability/ghsa-cqj8-47ch-rvvq
 * @problem.severity warning
 */

import java

from MethodCall call
where
  (
    call.getMethod().getDeclaringType().hasQualifiedName("kotlin.io", "FilesKt")
    or
    call.getMethod().getDeclaringType().hasQualifiedName("kotlin.io", "FilesKt__UtilsKt")
  ) and
  call.getMethod().hasName(["createTempDir", "createTempFile"])
select call, "GHSA-cqj8-47ch-rvvq"
