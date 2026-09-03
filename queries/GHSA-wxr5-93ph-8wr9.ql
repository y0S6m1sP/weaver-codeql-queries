/**
 * @name GHSA-wxr5-93ph-8wr9 reachability
 * @description Untrusted data reaches a commons-beanutils property-path lookup, which can walk into an enum's ClassLoader through reflection (CVE-2025-48734).
 * @kind path-problem
 * @id java/reachability/ghsa-wxr5-93ph-8wr9
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsawxr593ph8wr9Config implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod()
          .getDeclaringType()
          .hasQualifiedName("org.apache.commons.beanutils",
            ["PropertyUtilsBean", "PropertyUtils", "BeanUtils", "BeanUtilsBean"]) and
      call.getMethod().hasName(["getProperty", "getNestedProperty"]) and
      sink.asExpr() = call.getArgument(1)
    )
  }
}

module Ghsawxr593ph8wr9Flow = TaintTracking::Global<Ghsawxr593ph8wr9Config>;

import Ghsawxr593ph8wr9Flow::PathGraph

from Ghsawxr593ph8wr9Flow::PathNode source, Ghsawxr593ph8wr9Flow::PathNode sink
where Ghsawxr593ph8wr9Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-wxr5-93ph-8wr9"
