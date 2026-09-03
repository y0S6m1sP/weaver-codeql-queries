/**
 * @name GHSA-w33c-445m-f8w7 reachability
 * @description The app builds a GzipSource, whose header parsing reads the extra-field length as signed instead of unsigned, letting crafted GZIP data throw an unchecked exception and crash the decompression pipeline (CVE-2023-3635).
 * @kind problem
 * @id java/reachability/ghsa-w33c-445m-f8w7
 * @problem.severity warning
 */

import java

from ClassInstanceExpr ctor
where ctor.getConstructedType().hasQualifiedName("okio", "GzipSource")
select ctor, "GHSA-w33c-445m-f8w7"
