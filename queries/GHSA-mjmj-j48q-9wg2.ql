/**
 * @name GHSA-mjmj-j48q-9wg2 reachability
 * @description Unsafe SnakeYAML Yaml construction reaches a load call, allowing attacker-controlled YAML to instantiate arbitrary Java classes (CVE-2022-1471).
 * @kind problem
 * @id java/reachability/ghsa-mjmj-j48q-9wg2
 * @problem.severity warning
 */

import java
import semmle.code.java.dataflow.DataFlow

from ClassInstanceExpr ctor, MethodCall loadCall
where
  ctor.getConstructedType().getSourceDeclaration().hasQualifiedName("org.yaml.snakeyaml", "Yaml") and
  not exists(Expr arg |
    arg = ctor.getAnArgument() and
    arg.getType()
        .(RefType)
        .getSourceDeclaration()
        .hasQualifiedName("org.yaml.snakeyaml.constructor", "SafeConstructor")
  ) and
  loadCall
      .getMethod()
      .getDeclaringType()
      .getSourceDeclaration()
      .hasQualifiedName("org.yaml.snakeyaml", "Yaml") and
  loadCall.getMethod().hasName(["load", "loadAs", "loadAll"]) and
  DataFlow::localExprFlow(ctor, loadCall.getQualifier())
select ctor, "GHSA-mjmj-j48q-9wg2"
