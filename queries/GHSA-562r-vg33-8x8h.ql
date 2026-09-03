/**
 * @name GHSA-562r-vg33-8x8h reachability
 * @description Calling PreparedStatement.setBinaryStream or setCharacterStream without a length makes pgjdbc spill data to a world-readable temp file.
 * @kind problem
 * @id java/reachability/ghsa-562r-vg33-8x8h
 * @problem.severity warning
 */

import java

from MethodCall call
where
  call.getMethod().getDeclaringType().hasQualifiedName("java.sql", "PreparedStatement") and
  call.getMethod().hasName(["setBinaryStream", "setCharacterStream"]) and
  call.getNumArgument() = 2
select call, "GHSA-562r-vg33-8x8h"
