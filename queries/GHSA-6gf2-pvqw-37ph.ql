/**
 * @name GHSA-6gf2-pvqw-37ph reachability
 * @description Untrusted input reaching LogFormatUtils.formatValue can be logged with unescaped control characters, allowing log injection (CVE-2021-22060).
 * @kind path-problem
 * @id java/reachability/ghsa-6gf2-pvqw-37ph
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa6gf2pvqw37phConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod()
          .getDeclaringType()
          .getSourceDeclaration()
          .hasQualifiedName("org.springframework.core.log", "LogFormatUtils") and
      call.getMethod().hasName("formatValue") and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsa6gf2pvqw37phFlow = TaintTracking::Global<Ghsa6gf2pvqw37phConfig>;

import Ghsa6gf2pvqw37phFlow::PathGraph

from Ghsa6gf2pvqw37phFlow::PathNode source, Ghsa6gf2pvqw37phFlow::PathNode sink
where Ghsa6gf2pvqw37phFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-6gf2-pvqw-37ph"
