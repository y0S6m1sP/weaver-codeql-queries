/**
 * @name GHSA-j379-9jr9-w5cq reachability
 * @description Flags registration of Retrofit's JaxbConverterFactory, which parses XML responses with external entities enabled.
 * @kind problem
 * @id java/reachability/ghsa-j379-9jr9-w5cq
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod()
      .getDeclaringType()
      .hasQualifiedName("retrofit2.converter.jaxb", "JaxbConverterFactory") and
  call.getMethod().hasName("create")
select call, "GHSA-j379-9jr9-w5cq"
