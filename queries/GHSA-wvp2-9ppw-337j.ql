/**
 * @name GHSA-wvp2-9ppw-337j reachability
 * @description Flags Armeria ServerBuilder.decoratorUnder registrations, whose prefix matching can be bypassed by a semicolon matrix-variable segment.
 * @kind problem
 * @id java/reachability/ghsa-wvp2-9ppw-337j
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod()
      .getDeclaringType()
      .hasQualifiedName("com.linecorp.armeria.server", "ServerBuilder") and
  call.getMethod().hasName("decoratorUnder")
select call, "GHSA-wvp2-9ppw-337j"
