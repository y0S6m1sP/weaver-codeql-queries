/**
 * @name GHSA-4wp7-92pw-q264 reachability
 * @description A call to DataBinder setDisallowedFields/setAllowedFields can still be bypassed because the allowed-pattern matcher stayed case-sensitive while the disallowed-pattern matcher was forced to lowercase (CVE-2025-22233).
 * @kind problem
 * @id java/reachability/ghsa-4wp7-92pw-q264
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod().hasName(["setDisallowedFields", "setAllowedFields"]) and
  call.getMethod()
      .getDeclaringType()
      .getAnAncestor()
      .hasQualifiedName("org.springframework.validation", "DataBinder")
select call, "GHSA-4wp7-92pw-q264"
