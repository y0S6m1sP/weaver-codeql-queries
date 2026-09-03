/**
 * @name GHSA-cm33-6792-r9fm reachability
 * @description Untrusted data reaches the name argument of a DefaultDnsQuestion constructor, which is not validated for null bytes or RFC 1035 length limits and can let an attacker bypass a hostname allowlist check (CVE-2026-42579).
 * @kind path-problem
 * @id java/reachability/ghsa-cm33-6792-r9fm
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsacm336792r9fmConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(ClassInstanceExpr ctor |
      ctor.getConstructedType()
          .getSourceDeclaration()
          .hasQualifiedName("io.netty.handler.codec.dns", "DefaultDnsQuestion") and
      sink.asExpr() = ctor.getArgument(0)
    )
  }
}

module Ghsacm336792r9fmFlow = TaintTracking::Global<Ghsacm336792r9fmConfig>;

import Ghsacm336792r9fmFlow::PathGraph

from Ghsacm336792r9fmFlow::PathNode source, Ghsacm336792r9fmFlow::PathNode sink
where Ghsacm336792r9fmFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-cm33-6792-r9fm"
