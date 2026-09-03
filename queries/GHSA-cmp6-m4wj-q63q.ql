/**
 * @name GHSA-cmp6-m4wj-q63q reachability
 * @description Flags untrusted data flowing into an LZ4 decompressor, where it can cause stale buffer data to leak into the decompressed output.
 * @kind path-problem
 * @id java/reachability/ghsa-cmp6-m4wj-q63q
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsacmp6m4wjq63qConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      (
        call.getMethod()
            .getDeclaringType()
            .hasQualifiedName("net.jpountz.lz4", "LZ4SafeDecompressor")
        or
        call.getMethod()
            .getDeclaringType()
            .hasQualifiedName("net.jpountz.lz4", "LZ4FastDecompressor")
      ) and
      call.getMethod().hasName("decompress") and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsacmp6m4wjq63qFlow = TaintTracking::Global<Ghsacmp6m4wjq63qConfig>;

import Ghsacmp6m4wjq63qFlow::PathGraph

from Ghsacmp6m4wjq63qFlow::PathNode source, Ghsacmp6m4wjq63qFlow::PathNode sink
where Ghsacmp6m4wjq63qFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-cmp6-m4wj-q63q"
