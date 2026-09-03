/**
 * @name GHSA-hgj6-7826-r7m5 reachability
 * @description Untrusted data reaches Jackson databind readValue/readTree, where deserializing into an InetSocketAddress field triggers an eager, attacker-directed DNS lookup (CVE-2026-54514).
 * @kind path-problem
 * @id java/reachability/ghsa-hgj6-7826-r7m5
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsahgj67826r7m5Config implements DataFlow::ConfigSig {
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

module Ghsahgj67826r7m5Flow = TaintTracking::Global<Ghsahgj67826r7m5Config>;

import Ghsahgj67826r7m5Flow::PathGraph

from Ghsahgj67826r7m5Flow::PathNode source, Ghsahgj67826r7m5Flow::PathNode sink
where Ghsahgj67826r7m5Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-hgj6-7826-r7m5"
