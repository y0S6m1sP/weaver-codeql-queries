/**
 * @name GHSA-4wrc-f8pq-fpqp reachability
 * @description Constructing an HttpInvokerServiceExporter exposes an HTTP endpoint that deserializes the raw request body with plain Java deserialization, allowing gadget-chain attacks (CVE-2016-1000027).
 * @kind problem
 * @id java/reachability/ghsa-4wrc-f8pq-fpqp
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("org.springframework.remoting.httpinvoker", "HttpInvokerServiceExporter")
select ctor, "GHSA-4wrc-f8pq-fpqp"
