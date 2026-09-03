/**
 * @name GHSA-xpw8-rcwv-8f8p reachability
 * @description The app builds an HTTP/2 connection handler, which before the fix has no protection against a flood of RST_STREAM frames, the HTTP/2 Rapid Reset attack (CVE-2023-44487).
 * @kind problem
 * @id java/reachability/ghsa-xpw8-rcwv-8f8p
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
select call, "GHSA-xpw8-rcwv-8f8p"
