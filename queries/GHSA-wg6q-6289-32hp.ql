/**
 * @name GHSA-wg6q-6289-32hp reachability
 * @description NOT CHECKABLE: Bouncy Castle's composite-signature verifier wrongly accepts an empty signature sequence as valid. The vulnerable code path is chosen by the algorithm OID of the data being verified at runtime, not by any distinct method the verifying app calls (CVE-2026-5588).
 * @kind problem
 * @id java/reachability/ghsa-wg6q-6289-32hp
 * @problem.severity warning
 */

import java

from File f
where none()
select f, "GHSA-wg6q-6289-32hp"
