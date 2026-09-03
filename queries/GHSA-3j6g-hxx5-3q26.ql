/**
 * @name GHSA-3j6g-hxx5-3q26 reachability
 * @description NOT CHECKABLE: a timing side channel in Kafka's SASL/PLAIN and SCRAM password/key comparisons, driven entirely by the JDK's SASL framework during the authentication handshake, not by any app-callable method (CVE-2021-38153).
 * @kind problem
 * @id java/reachability/ghsa-3j6g-hxx5-3q26
 * @problem.severity warning
 */

import java

from File f
where none()
select f, "GHSA-3j6g-hxx5-3q26"
