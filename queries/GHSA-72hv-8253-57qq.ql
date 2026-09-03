/**
 * @name GHSA-72hv-8253-57qq reachability
 * @description Flags creation of a Jackson core non-blocking (async) parser, whose code path never enforces the maxNumberLength limit on JSON numbers, allowing excessive memory/CPU use.
 * @kind problem
 * @id java/reachability/ghsa-72hv-8253-57qq
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod()
      .getDeclaringType()
      .getSourceDeclaration()
      .hasQualifiedName("com.fasterxml.jackson.core", "JsonFactory") and
  call.getMethod()
      .hasName(["createNonBlockingByteArrayParser", "createNonBlockingByteBufferParser"])
select call, "GHSA-72hv-8253-57qq"
