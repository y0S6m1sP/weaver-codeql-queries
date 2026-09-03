/**
 * @name GHSA-8p8g-f9vg-r7xr reachability
 * @description Flags tainted input reaching a Retrofit service call whose @Path parameter is marked encoded=true.
 * @kind path-problem
 * @id java/reachability/ghsa-8p8g-f9vg-r7xr
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa8p8gf9vgr7xrConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call, Parameter p, Annotation a |
      p.getCallable() = call.getMethod() and
      a = p.getAnAnnotation() and
      a.getType().hasQualifiedName("retrofit2.http", "Path") and
      a.getBooleanValue("encoded") = true and
      sink.asExpr() = call.getArgument(p.getPosition())
    )
  }
}

module Ghsa8p8gf9vgr7xrFlow = TaintTracking::Global<Ghsa8p8gf9vgr7xrConfig>;

import Ghsa8p8gf9vgr7xrFlow::PathGraph

from Ghsa8p8gf9vgr7xrFlow::PathNode source, Ghsa8p8gf9vgr7xrFlow::PathNode sink
where Ghsa8p8gf9vgr7xrFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-8p8g-f9vg-r7xr"
