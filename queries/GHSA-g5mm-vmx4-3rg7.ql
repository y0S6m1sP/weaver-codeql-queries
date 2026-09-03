/**
 * @name GHSA-g5mm-vmx4-3rg7 reachability
 * @description A call to DataBinder setDisallowedFields/setAllowedFields only lowercases the first character of each pattern part, so a field can still bind unless it is listed with both an upper-case and lower-case first letter (CVE-2022-22968).
 * @kind problem
 * @id java/reachability/ghsa-g5mm-vmx4-3rg7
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
select call, "GHSA-g5mm-vmx4-3rg7"
