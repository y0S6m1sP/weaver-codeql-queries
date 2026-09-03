/**
 * @name GHSA-5x3r-wrvg-rp6q reachability
 * @description The app builds an HTTP/2 connection handler, which allows unlimited concurrent streams per connection unless the app explicitly sets a stream limit, risking memory exhaustion (CVE-2026-47244).
 * @kind problem
 * @id java/reachability/ghsa-5x3r-wrvg-rp6q
 * @problem.severity warning
 */

import java
import semmle.code.java.dataflow.DataFlow

private predicate hasMaxConcurrentStreamsGuard(MethodCall buildCall) {
  exists(MethodCall initialSettingsCall, MethodCall maxConcurrentStreamsCall |
    initialSettingsCall.getMethod().hasName("initialSettings") and
    maxConcurrentStreamsCall.getMethod().hasName("maxConcurrentStreams") and
    maxConcurrentStreamsCall.getQualifier() = initialSettingsCall and
    DataFlow::localExprFlow(initialSettingsCall.getQualifier(), buildCall.getQualifier())
  )
}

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
  call.getMethod().hasName("build") and
  not hasMaxConcurrentStreamsGuard(call)
select call, "GHSA-5x3r-wrvg-rp6q"
