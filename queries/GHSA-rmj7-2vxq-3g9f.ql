/**
 * @name GHSA-rmj7-2vxq-3g9f reachability
 * @description Flags calls to BasicPolymorphicTypeValidator.Builder.allowIfSubTypeIsArray(), which allow-lists any array type without checking its element type against the rest of the allow-list (CVE-2026-54513).
 * @kind problem
 * @id java/reachability/ghsa-rmj7-2vxq-3g9f
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod()
      .getDeclaringType()
      .getSourceDeclaration()
      .hasQualifiedName("com.fasterxml.jackson.databind.jsontype",
        "BasicPolymorphicTypeValidator$Builder") and
  call.getMethod().hasName("allowIfSubTypeIsArray")
select call, "GHSA-rmj7-2vxq-3g9f"
