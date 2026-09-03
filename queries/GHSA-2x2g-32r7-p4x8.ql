/**
 * @name GHSA-2x2g-32r7-p4x8 reachability
 * @description Untrusted data reaches a Kafka client's config map or Properties. Before the fix, Kafka's config providers automatically resolve `${provider:...}` placeholders found in any config value, so a tainted value can make Kafka read an arbitrary file (CVE-2024-31141).
 * @kind path-problem
 * @id java/reachability/ghsa-2x2g-32r7-p4x8
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa2x2g32r7p4x8Config implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(ClassInstanceExpr ctor |
      ctor.getConstructedType()
          .getSourceDeclaration()
          .hasQualifiedName("org.apache.kafka.clients.producer", "KafkaProducer") and
      sink.asExpr() = ctor.getArgument(0)
    )
    or
    exists(ClassInstanceExpr ctor |
      ctor.getConstructedType()
          .getSourceDeclaration()
          .hasQualifiedName("org.apache.kafka.clients.consumer", "KafkaConsumer") and
      sink.asExpr() = ctor.getArgument(0)
    )
    or
    exists(MethodCall call |
      call.getMethod()
          .getDeclaringType()
          .hasQualifiedName("org.apache.kafka.clients.admin", "AdminClient") and
      call.getMethod().hasName("create") and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsa2x2g32r7p4x8Flow = TaintTracking::Global<Ghsa2x2g32r7p4x8Config>;

import Ghsa2x2g32r7p4x8Flow::PathGraph

from Ghsa2x2g32r7p4x8Flow::PathNode source, Ghsa2x2g32r7p4x8Flow::PathNode sink
where Ghsa2x2g32r7p4x8Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-2x2g-32r7-p4x8"
