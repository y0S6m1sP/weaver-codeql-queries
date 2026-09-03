/**
 * @name GHSA-g6hg-4v3c-6jq7 reachability
 * @description Untrusted data reaches a tsfile Regexp filter, which compiles it directly with Pattern.compile with no size or complexity limit, causing catastrophic backtracking (CVE-2022-43766).
 * @kind path-problem
 * @id java/reachability/ghsa-g6hg-4v3c-6jq7
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsag6hg4v3c6jq7Config implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(ClassInstanceExpr ctor |
      ctor.getConstructedType()
          .getSourceDeclaration()
          .hasQualifiedName("org.apache.iotdb.tsfile.read.filter.operator", "Regexp") and
      sink.asExpr() = ctor.getArgument(0)
    )
    or
    exists(MethodCall call |
      call.getMethod()
          .getDeclaringType()
          .hasQualifiedName("org.apache.iotdb.tsfile.read.filter", "ValueFilter") and
      call.getMethod().hasName("regexp") and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsag6hg4v3c6jq7Flow = TaintTracking::Global<Ghsag6hg4v3c6jq7Config>;

import Ghsag6hg4v3c6jq7Flow::PathGraph

from Ghsag6hg4v3c6jq7Flow::PathNode source, Ghsag6hg4v3c6jq7Flow::PathNode sink
where Ghsag6hg4v3c6jq7Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-g6hg-4v3c-6jq7"
