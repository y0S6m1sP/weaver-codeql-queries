/**
 * @name GHSA-wjpw-4j6x-6rwh reachability
 * @description Untrusted data reaches Jetty's HttpURI parser. Several authority/host parsing differences let other HTTP-aware components disagree with HttpURI about which host or path a request targets, enabling security control bypass (CVE-2025-11143).
 * @kind path-problem
 * @id java/reachability/ghsa-wjpw-4j6x-6rwh
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsawjpw4j6x6rwhConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(ClassInstanceExpr ctor |
      ctor.getConstructedType()
          .getSourceDeclaration()
          .hasQualifiedName("org.eclipse.jetty.http", "HttpURI") and
      sink.asExpr() = ctor.getArgument(0)
    )
    or
    exists(MethodCall call |
      call.getMethod()
          .getDeclaringType()
          .getSourceDeclaration()
          .hasQualifiedName("org.eclipse.jetty.http", "HttpURI") and
      call.getMethod().hasName(["parse", "parseConnect"]) and
      sink.asExpr() = call.getArgument(0)
    )
    or
    exists(MethodCall call |
      call.getMethod()
          .getDeclaringType()
          .getSourceDeclaration()
          .hasQualifiedName("org.eclipse.jetty.http", "HttpURI") and
      call.getMethod().hasName("parseRequestTarget") and
      sink.asExpr() = call.getArgument(1)
    )
  }
}

module Ghsawjpw4j6x6rwhFlow = TaintTracking::Global<Ghsawjpw4j6x6rwhConfig>;

import Ghsawjpw4j6x6rwhFlow::PathGraph

from Ghsawjpw4j6x6rwhFlow::PathNode source, Ghsawjpw4j6x6rwhFlow::PathNode sink
where Ghsawjpw4j6x6rwhFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-wjpw-4j6x-6rwh"
