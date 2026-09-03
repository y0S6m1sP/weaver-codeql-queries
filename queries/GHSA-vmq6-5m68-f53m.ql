/**
 * @name GHSA-vmq6-5m68-f53m reachability
 * @description The app builds a logback receiver that reads serialized logging events from the network. A crafted payload can crash the app (CVE-2023-6378).
 * @kind problem
 * @id java/reachability/ghsa-vmq6-5m68-f53m
 * @problem.severity warning
 */

import java

private predicate isLogbackReceiverType(RefType t) {
  t.hasQualifiedName("ch.qos.logback.classic.net.server",
    ["ServerSocketReceiver", "SSLServerSocketReceiver"]) or
  t.hasQualifiedName("ch.qos.logback.classic.net", ["SocketReceiver", "SSLSocketReceiver"])
}

from ClassInstanceExpr ctor
where isLogbackReceiverType(ctor.getConstructedType())
select ctor, "GHSA-vmq6-5m68-f53m"
