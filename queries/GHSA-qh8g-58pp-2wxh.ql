/**
 * @name GHSA-qh8g-58pp-2wxh reachability
 * @description Untrusted data reaches Jetty's HttpURI parser. Its authority parser does not fully validate a URI's user-info part, letting a browser and HttpURI disagree about the target host, enabling SSRF and open-redirect bypasses (CVE-2024-6763).
 * @kind path-problem
 * @id java/reachability/ghsa-qh8g-58pp-2wxh
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsaqh8g58pp2wxhConfig implements DataFlow::ConfigSig {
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

module Ghsaqh8g58pp2wxhFlow = TaintTracking::Global<Ghsaqh8g58pp2wxhConfig>;

import Ghsaqh8g58pp2wxhFlow::PathGraph

from Ghsaqh8g58pp2wxhFlow::PathNode source, Ghsaqh8g58pp2wxhFlow::PathNode sink
where Ghsaqh8g58pp2wxhFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-qh8g-58pp-2wxh"
