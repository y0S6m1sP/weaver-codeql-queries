/**
 * @name GHSA-prj3-ccx8-p6x4 reachability
 * @description The app builds an HTTP/2 connection handler, which can be tricked by malformed control frames into resetting streams itself, bypassing the concurrent stream limit (CVE-2025-55163, MadeYouReset).
 * @kind problem
 * @id java/reachability/ghsa-prj3-ccx8-p6x4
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
select call, "GHSA-prj3-ccx8-p6x4"
