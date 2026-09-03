/**
 * @name GHSA-727h-hrw8-jg8q reachability
 * @description Tainted data reaching a pgjdbc connection string or the loggerFile/loggerLevel setters can let an attacker write an arbitrary file via the loggerFile property.
 * @kind path-problem
 * @id java/reachability/ghsa-727h-hrw8-jg8q
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsa727hhrw8jg8qConfig implements DataFlow::ConfigSig {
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

module Ghsa727hhrw8jg8qFlow = TaintTracking::Global<Ghsa727hhrw8jg8qConfig>;

import Ghsa727hhrw8jg8qFlow::PathGraph

from Ghsa727hhrw8jg8qFlow::PathNode source, Ghsa727hhrw8jg8qFlow::PathNode sink
where Ghsa727hhrw8jg8qFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-727h-hrw8-jg8q"
