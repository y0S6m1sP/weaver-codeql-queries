/**
 * @name GHSA-w9fj-cfpg-grvv reachability
 * @description The app builds an HTTP/2 connection handler, which does not limit CONTINUATION frames without an END_HEADERS flag, letting an attacker force unbounded frame processing (CVE-2026-33871).
 * @kind problem
 * @id java/reachability/ghsa-w9fj-cfpg-grvv
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod()
      .getDeclaringType()
      .getSourceDeclaration()
      .hasQualifiedName("io.netty.handler.codec.http2",
        [
          "Http2FrameCodecBuilder", "HttpToHttp2ConnectionHandlerBuilder",
          "Http2MultiplexCodecBuilder"
        ]) and
  call.getMethod().hasName("build")
select call, "GHSA-w9fj-cfpg-grvv"
