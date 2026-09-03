/**
 * @name GHSA-wf8f-6423-gfxg reachability
 * @description Flags calls to the 3-argument JsonFactory.createParser(byte[] data, int offset, int len) overload; parse error messages from this overload can leak leftover bytes from a pooled/reused buffer (CVE-2025-49128).
 * @kind problem
 * @id java/reachability/ghsa-wf8f-6423-gfxg
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod()
      .getDeclaringType()
      .getSourceDeclaration()
      .hasQualifiedName("com.fasterxml.jackson.core", "JsonFactory") and
  call.getMethod().hasName("createParser") and
  call.getNumArgument() = 3 and
  call.getArgument(0).getType() instanceof Array
select call, "GHSA-wf8f-6423-gfxg"
