/**
 * @name GHSA-r38f-c4h4-hqq2 reachability
 * @description Calling ResultSet.refreshRow lets pgjdbc build an unescaped SQL query from the result set's column names, enabling SQL injection via a malicious column name.
 * @kind problem
 * @id java/reachability/ghsa-r38f-c4h4-hqq2
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod().getDeclaringType().hasQualifiedName("java.sql", "ResultSet") and
  call.getMethod().hasName("refreshRow")
select call, "GHSA-r38f-c4h4-hqq2"
