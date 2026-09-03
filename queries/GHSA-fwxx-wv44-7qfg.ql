/**
 * @name GHSA-fwxx-wv44-7qfg reachability
 * @description NOT CHECKABLE: Spring Cloud Gateway Server Webflux evaluates SpEL in route filter arguments without enough restriction, letting an attacker who reaches the exposed gateway actuator endpoint leak secrets (CVE-2025-41253).
 * @kind problem
 * @id java/reachability/ghsa-fwxx-wv44-7qfg
 * @problem.severity warning
 */

import java

from File f
where none()
select f, "GHSA-fwxx-wv44-7qfg"
