/**
 * @name GHSA-3pxv-7cmr-fjr4 reachability
 * @description The app builds an XmlLayout, which does not strip characters forbidden by the XML 1.0 spec and can produce invalid, silently dropped log output (CVE-2026-34480).
 * @kind problem
 * @id java/reachability/ghsa-3pxv-7cmr-fjr4
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod()
      .getDeclaringType()
      .getSourceDeclaration()
      .hasQualifiedName("org.apache.logging.log4j.core.layout", "XmlLayout") and
  call.getMethod().hasName(["newBuilder", "createDefaultLayout", "createLayout"])
select call, "GHSA-3pxv-7cmr-fjr4"
