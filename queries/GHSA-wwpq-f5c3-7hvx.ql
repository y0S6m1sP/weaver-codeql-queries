/**
 * @name GHSA-wwpq-f5c3-7hvx reachability
 * @description A call to ApplicationTemp.getDir() or getDir(String) can create or reuse a predictable per-app temp directory without checking who owns it, letting a local attacker who already has access to the same host pre-create it (CVE-2026-40973).
 * @kind problem
 * @id java/reachability/ghsa-wwpq-f5c3-7hvx
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod()
      .getDeclaringType()
      .getSourceDeclaration()
      .hasQualifiedName("org.springframework.boot.system", "ApplicationTemp") and
  call.getMethod().hasName("getDir")
select call, "GHSA-wwpq-f5c3-7hvx"
