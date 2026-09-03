/**
 * @name GHSA-5mg8-w23w-74h3 reachability
 * @description Flags calls to Guava's Files.createTempDir(), which creates a directory with insecure, world-readable permissions.
 * @kind problem
 * @id java/reachability/ghsa-5mg8-w23w-74h3
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod().getDeclaringType().hasQualifiedName("com.google.common.io", "Files") and
  call.getMethod().hasName("createTempDir")
select call, "GHSA-5mg8-w23w-74h3"
