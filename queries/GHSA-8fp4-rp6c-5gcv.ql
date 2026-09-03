/**
 * @name GHSA-8fp4-rp6c-5gcv reachability
 * @description Flags Armeria FileService registrations that expose a local filesystem directory, path, or classpath root.
 * @kind problem
 * @id java/reachability/ghsa-8fp4-rp6c-5gcv
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod()
      .getDeclaringType()
      .hasQualifiedName("com.linecorp.armeria.server.file", "FileService") and
  call.getMethod().hasName(["of", "builder"]) and
  (
    call.getNumArgument() = 1 and
    (
      call.getArgument(0).getType().(RefType).hasQualifiedName("java.io", "File") or
      call.getArgument(0).getType().(RefType).hasQualifiedName("java.nio.file", "Path")
    )
    or
    call.getNumArgument() = 2 and
    call.getArgument(0).getType().(RefType).hasQualifiedName("java.lang", "ClassLoader") and
    call.getArgument(1).getType() instanceof TypeString
  )
select call, "GHSA-8fp4-rp6c-5gcv"
