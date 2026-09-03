/**
 * @name GHSA-7g24-qg88-p43q reachability
 * @description The app sets a PBES2 iteration count below 1000 when encrypting a JWE, making the password-derived key easy to brute-force offline (CVE-2023-31582).
 * @kind problem
 * @id java/reachability/ghsa-7g24-qg88-p43q
 * @problem.severity warning
 */

import java

private int constantIntValue(Expr e) {
  result = e.(CompileTimeConstantExpr).getIntValue()
  or
  result = e.(LongLiteral).getValue().toInt()
}

private predicate isPbes2IterationCountHeaderName(Expr e) {
  e.(CompileTimeConstantExpr).getStringValue() = "p2c"
  or
  exists(Field f | f = e.(FieldAccess).getField() |
    f.getDeclaringType().hasQualifiedName("org.jose4j.jwx", "HeaderParameterNames") and
    f.hasName("PBES2_ITERATION_COUNT")
  )
}

from MethodCall call
where
  call.getMethod().getDeclaringType().hasQualifiedName("org.jose4j.jwx", "JsonWebStructure") and
  call.getMethod().hasName("setHeader") and
  isPbes2IterationCountHeaderName(call.getArgument(0)) and
  constantIntValue(call.getArgument(1)) < 1000
  or
  call.getMethod()
      .getDeclaringType()
      .hasQualifiedName("org.jose4j.jwe", "Pbes2HmacShaWithAesKeyWrapAlgorithm") and
  call.getMethod().hasName("setDefaultIterationCount") and
  constantIntValue(call.getArgument(0)) < 1000
select call, "GHSA-7g24-qg88-p43q"
