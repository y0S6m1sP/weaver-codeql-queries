/**
 * @name GHSA-673j-qm5f-xpv8 reachability
 * @description Tainted data reaching a pgjdbc connection string or the loggerFile/loggerLevel setters can let an attacker write an arbitrary file via the loggerFile property.
 * @kind path-problem
 * @id java/reachability/ghsa-673j-qm5f-xpv8
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa673jqm5fxpv8Config implements DataFlow::ConfigSig {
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
      call.getMethod().hasName(["setLoggerFile", "setLoggerLevel"]) and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsa673jqm5fxpv8Flow = TaintTracking::Global<Ghsa673jqm5fxpv8Config>;

import Ghsa673jqm5fxpv8Flow::PathGraph

from Ghsa673jqm5fxpv8Flow::PathNode source, Ghsa673jqm5fxpv8Flow::PathNode sink
where Ghsa673jqm5fxpv8Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-673j-qm5f-xpv8"
