/**
 * @name GHSA-563q-j3cm-6jxm reachability
 * @description The app builds an HTTP/2 connection handler, and a client-supplied SETTINGS_MAX_HEADER_LIST_SIZE value can crash the response write path (CVE-2026-50560).
 * @kind problem
 * @id java/reachability/ghsa-563q-j3cm-6jxm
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
select call, "GHSA-563q-j3cm-6jxm"
