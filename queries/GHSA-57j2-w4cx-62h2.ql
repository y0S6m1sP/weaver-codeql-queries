/**
 * @name GHSA-57j2-w4cx-62h2 reachability
 * @description Untrusted data reaches Jackson databind readValue/readTree, where deeply nested untyped JSON can crash the app with a stack overflow (CVE-2020-36518).
 * @kind path-problem
 * @id java/reachability/ghsa-57j2-w4cx-62h2
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa57j2w4cx62h2Config implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod()
          .getDeclaringType()
          .getSourceDeclaration()
          .hasQualifiedName("com.fasterxml.jackson.databind", ["ObjectMapper", "ObjectReader"]) and
      call.getMethod().hasName(["readValue", "readTree"]) and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsa57j2w4cx62h2Flow = TaintTracking::Global<Ghsa57j2w4cx62h2Config>;

import Ghsa57j2w4cx62h2Flow::PathGraph

from Ghsa57j2w4cx62h2Flow::PathNode source, Ghsa57j2w4cx62h2Flow::PathNode sink
where Ghsa57j2w4cx62h2Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-57j2-w4cx-62h2"
