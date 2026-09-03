/**
 * @name GHSA-w573-9ffj-6ff9 reachability
 * @description The app opts a domain socket channel (Epoll or KQueue) into DomainSocketReadMode.FILE_DESCRIPTORS, a native code path that can crash when a peer sends two file descriptors in one control message (CVE-2026-45536).
 * @kind problem
 * @id java/reachability/ghsa-w573-9ffj-6ff9
 * @problem.severity warning
 */

import java

from MethodCall call
where
  (
    call.getMethod()
        .getDeclaringType()
        .getSourceDeclaration()
        .hasQualifiedName("io.netty.channel.epoll", "EpollDomainSocketChannelConfig") or
    call.getMethod()
        .getDeclaringType()
        .getSourceDeclaration()
        .hasQualifiedName("io.netty.channel.kqueue", "KQueueDomainSocketChannelConfig")
  ) and
  call.getMethod().hasName("setReadMode") and
  call.getArgument(0).(FieldAccess).getField().hasName("FILE_DESCRIPTORS")
select call, "GHSA-w573-9ffj-6ff9"
