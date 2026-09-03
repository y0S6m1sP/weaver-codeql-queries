/**
 * @name GHSA-7r82-7xv7-xcpj reachability
 * @description Untrusted data reaches URIUtils.extractHost, which before the fix can parse the wrong host out of a malformed authority component (CVE-2020-13956).
 * @kind path-problem
 * @id java/reachability/ghsa-7r82-7xv7-xcpj
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa7r827xv7xcpjConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod()
          .getDeclaringType()
          .hasQualifiedName("org.apache.http.client.utils", "URIUtils") and
      call.getMethod().hasName("extractHost") and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsa7r827xv7xcpjFlow = TaintTracking::Global<Ghsa7r827xv7xcpjConfig>;

import Ghsa7r827xv7xcpjFlow::PathGraph

from Ghsa7r827xv7xcpjFlow::PathNode source, Ghsa7r827xv7xcpjFlow::PathNode sink
where Ghsa7r827xv7xcpjFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-7r82-7xv7-xcpj"
