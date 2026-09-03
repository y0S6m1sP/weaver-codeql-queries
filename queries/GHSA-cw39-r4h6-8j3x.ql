/**
 * @name GHSA-cw39-r4h6-8j3x reachability
 * @description Untrusted data flows into MessagePack.newDefaultUnpacker; an EXT32 value with an attacker-declared length can exhaust the heap.
 * @kind path-problem
 * @id java/reachability/ghsa-cw39-r4h6-8j3x
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsacw39r4h68j3xConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod().getDeclaringType().hasQualifiedName("org.msgpack.core", "MessagePack") and
      call.getMethod().hasName("newDefaultUnpacker") and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsacw39r4h68j3xFlow = TaintTracking::Global<Ghsacw39r4h68j3xConfig>;

import Ghsacw39r4h68j3xFlow::PathGraph

from Ghsacw39r4h68j3xFlow::PathNode source, Ghsacw39r4h68j3xFlow::PathNode sink
where Ghsacw39r4h68j3xFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-cw39-r4h6-8j3x"
