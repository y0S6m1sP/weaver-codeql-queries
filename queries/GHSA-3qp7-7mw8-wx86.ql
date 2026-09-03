/**
 * @name GHSA-3qp7-7mw8-wx86 reachability
 * @description The app builds an IpSubnetFilter. For IPv6 rules, it looks up addresses with a broken comparison that ANDs the incoming address with the rule's network address instead of its subnet mask, so a crafted address can bypass the filter (CVE-2026-44249).
 * @kind problem
 * @id java/reachability/ghsa-3qp7-7mw8-wx86
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where
  ctor.getConstructedType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.ipfilter", "IpSubnetFilter")
select ctor, "GHSA-3qp7-7mw8-wx86"
