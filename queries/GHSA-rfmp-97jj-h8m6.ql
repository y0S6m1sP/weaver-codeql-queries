/**
 * @name GHSA-rfmp-97jj-h8m6 reachability
 * @description Untrusted input reaching LogFormatUtils.formatValue can be logged with unescaped newline characters, allowing log injection (CVE-2021-22096).
 * @kind path-problem
 * @id java/reachability/ghsa-rfmp-97jj-h8m6
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsarfmp97jjh8m6Config implements DataFlow::ConfigSig {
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

module Ghsarfmp97jjh8m6Flow = TaintTracking::Global<Ghsarfmp97jjh8m6Config>;

import Ghsarfmp97jjh8m6Flow::PathGraph

from Ghsarfmp97jjh8m6Flow::PathNode source, Ghsarfmp97jjh8m6Flow::PathNode sink
where Ghsarfmp97jjh8m6Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-rfmp-97jj-h8m6"
