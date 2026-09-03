/**
 * @name GHSA-cj7v-27pg-wf7q reachability
 * @description Untrusted data reaches Jetty's HttpURI parser. Its authority parser can accept an unexpected character and report the wrong host, letting code that trusts HttpURI act on the wrong host (CVE-2022-2047).
 * @kind path-problem
 * @id java/reachability/ghsa-cj7v-27pg-wf7q
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsacj7v27pgwf7qConfig implements DataFlow::ConfigSig {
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

module Ghsacj7v27pgwf7qFlow = TaintTracking::Global<Ghsacj7v27pgwf7qConfig>;

import Ghsacj7v27pgwf7qFlow::PathGraph

from Ghsacj7v27pgwf7qFlow::PathNode source, Ghsacj7v27pgwf7qFlow::PathNode sink
where Ghsacj7v27pgwf7qFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-cj7v-27pg-wf7q"
