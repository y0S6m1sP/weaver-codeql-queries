/**
 * @name GHSA-3cqm-mf7h-prrj reachability
 * @description The app builds an OkHttpClient with the library's default hostname verifier, which can accept a Unicode confusable character as matching an ASCII hostname (CVE-2021-0341).
 * @kind problem
 * @id java/reachability/ghsa-3cqm-mf7h-prrj
 * @problem.severity warning
 */

import java

from Expr build
where
  exists(ClassInstanceExpr ctor |
    ctor.getConstructedType().hasQualifiedName("okhttp3", "OkHttpClient") and
    ctor.getNumArgument() = 0 and
    build = ctor
  )
  or
  exists(MethodCall call |
    call.getMethod()
        .getDeclaringType()
        .getSourceDeclaration()
        .hasQualifiedName("okhttp3", "OkHttpClient$Builder") and
    call.getMethod().hasName("build") and
    build = call
  )
select build, "GHSA-3cqm-mf7h-prrj"
