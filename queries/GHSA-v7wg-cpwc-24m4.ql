/**
 * @name GHSA-v7wg-cpwc-24m4 reachability
 * @description Tainted data reaching a pgjdbc connection string or the socketFactory/sslfactory/sslhostnameverifier/sslpasswordcallback setters can make the driver instantiate an attacker-named class without checking it implements the expected interface.
 * @kind path-problem
 * @id java/reachability/ghsa-v7wg-cpwc-24m4
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

module Ghsav7wgcpwc24m4Config implements DataFlow::ConfigSig {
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
      call.getMethod()
          .hasName([
              "setSocketFactory", "setSslfactory", "setSslhostnameverifier",
              "setSslpasswordcallback"
            ]) and
      sink.asExpr() = call.getArgument(0)
    )
  }
}

module Ghsav7wgcpwc24m4Flow = TaintTracking::Global<Ghsav7wgcpwc24m4Config>;

import Ghsav7wgcpwc24m4Flow::PathGraph

from Ghsav7wgcpwc24m4Flow::PathNode source, Ghsav7wgcpwc24m4Flow::PathNode sink
where Ghsav7wgcpwc24m4Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-v7wg-cpwc-24m4"
