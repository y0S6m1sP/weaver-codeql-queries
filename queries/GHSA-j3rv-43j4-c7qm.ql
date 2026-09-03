/**
 * @name GHSA-j3rv-43j4-c7qm reachability
 * @description Untrusted data reaches Jackson databind readValue/readTree, where a generic type argument in a polymorphic type ID can bypass the configured PolymorphicTypeValidator (CVE-2026-54512).
 * @kind path-problem
 * @id java/reachability/ghsa-j3rv-43j4-c7qm
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsaj3rv43j4c7qmConfig implements DataFlow::ConfigSig {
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

module Ghsaj3rv43j4c7qmFlow = TaintTracking::Global<Ghsaj3rv43j4c7qmConfig>;

import Ghsaj3rv43j4c7qmFlow::PathGraph

from Ghsaj3rv43j4c7qmFlow::PathNode source, Ghsaj3rv43j4c7qmFlow::PathNode sink
where Ghsaj3rv43j4c7qmFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-j3rv-43j4-c7qm"
