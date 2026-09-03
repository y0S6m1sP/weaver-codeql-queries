/**
 * @name GHSA-98qh-xjc8-98pq reachability
 * @description Tainted data reaching a pgjdbc connection string or setUrl can point the driver at a malicious server that stalls the client with an expensive SCRAM-SHA-256 handshake.
 * @kind path-problem
 * @id java/reachability/ghsa-98qh-xjc8-98pq
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa98qhxjc898pqConfig implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      call.getMethod().getDeclaringType().hasQualifiedName("java.sql", "DriverManager") and
      call.getMethod().hasName("getConnection") and
      sink.asExpr() = call.getArgument(0)
    )
    or
    exists(MethodCall call |
      call.getMethod()
          .getDeclaringType()
          .hasQualifiedName("org.postgresql.ds.common", "BaseDataSource") and
      call.getMethod().hasName("setUrl") and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsa98qhxjc898pqFlow = TaintTracking::Global<Ghsa98qhxjc898pqConfig>;

import Ghsa98qhxjc898pqFlow::PathGraph

from Ghsa98qhxjc898pqFlow::PathNode source, Ghsa98qhxjc898pqFlow::PathNode sink
where Ghsa98qhxjc898pqFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-98qh-xjc8-98pq"
