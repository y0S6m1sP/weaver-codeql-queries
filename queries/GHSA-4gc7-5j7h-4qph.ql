/**
 * @name GHSA-4gc7-5j7h-4qph reachability
 * @description A call to DataBinder setDisallowedFields/setAllowedFields can still be bypassed by a case-sensitivity quirk in default-locale lowercasing (CVE-2024-38820).
 * @kind problem
 * @id java/reachability/ghsa-4gc7-5j7h-4qph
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
select call, "GHSA-4gc7-5j7h-4qph"
