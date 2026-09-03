/**
 * @name GHSA-389x-839f-4rhx reachability
 * @description NOT CHECKABLE: PlatformDependent's static initializer reads /etc/os-release with a byte limit that never counts null bytes, so an all-null-byte file can still cause an OutOfMemoryError with no source/sink pair to check (CVE-2025-25193).
 * @kind problem
 * @id java/reachability/ghsa-389x-839f-4rhx
 * @problem.severity warning
 */

import java

from File f
where none()
select f, "GHSA-389x-839f-4rhx"
