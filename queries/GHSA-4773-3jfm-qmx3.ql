/**
 * @name GHSA-4773-3jfm-qmx3 reachability
 * @description Enabling script-engine template views in Spring MVC or WebFlux, through ViewResolverRegistry.scriptTemplate() or a ScriptTemplateConfigurer, can leak file content from outside the configured template locations (CVE-2026-22737).
 * @kind problem
 * @id java/reachability/ghsa-4773-3jfm-qmx3
 * @problem.severity warning
 */

import java

from Expr e
where
  exists(MethodCall call |
    call.getMethod()
        .getDeclaringType()
        .getSourceDeclaration()
        .hasQualifiedName("org.springframework.web.reactive.config", "ViewResolverRegistry") and
    call.getMethod().hasName("scriptTemplate") and
    e = call
  )
  or
  exists(ClassInstanceExpr ctor |
    ctor.getConstructedType()
        .getSourceDeclaration()
        .hasQualifiedName("org.springframework.web.reactive.result.view.script",
          "ScriptTemplateConfigurer") and
    e = ctor
  )
  or
  exists(MethodCall call |
    call.getMethod()
        .getDeclaringType()
        .getSourceDeclaration()
        .hasQualifiedName("org.springframework.web.servlet.config.annotation",
          "ViewResolverRegistry") and
    call.getMethod().hasName("scriptTemplate") and
    e = call
  )
  or
  exists(ClassInstanceExpr ctor |
    ctor.getConstructedType()
        .getSourceDeclaration()
        .hasQualifiedName("org.springframework.web.servlet.view.script", "ScriptTemplateConfigurer") and
    e = ctor
  )
select e, "GHSA-4773-3jfm-qmx3"
