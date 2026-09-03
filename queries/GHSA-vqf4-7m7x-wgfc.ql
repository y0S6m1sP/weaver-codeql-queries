/**
 * @name GHSA-vqf4-7m7x-wgfc reachability
 * @description Flags untrusted data flowing into an LZ4 decompressor, where it can cause an out-of-bounds read or crash.
 * @kind path-problem
 * @id java/reachability/ghsa-vqf4-7m7x-wgfc
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsavqf47m7xwgfcConfig implements DataFlow::ConfigSig {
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

module Ghsavqf47m7xwgfcFlow = TaintTracking::Global<Ghsavqf47m7xwgfcConfig>;

import Ghsavqf47m7xwgfcFlow::PathGraph

from Ghsavqf47m7xwgfcFlow::PathNode source, Ghsavqf47m7xwgfcFlow::PathNode sink
where Ghsavqf47m7xwgfcFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-vqf4-7m7x-wgfc"
