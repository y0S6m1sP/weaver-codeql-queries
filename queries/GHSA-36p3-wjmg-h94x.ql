/**
 * @name GHSA-36p3-wjmg-h94x reachability
 * @description A Spring MVC handler with a POJO parameter binds it automatically. An attacker can use this binding to reach the ClassLoader through a property path (Spring4Shell / CVE-2022-22965).
 * @kind problem
 * @id java/reachability/ghsa-36p3-wjmg-h94x
 * @problem.severity warning
 */

import java

private predicate isSimpleValueType(Type t) {
  t instanceof PrimitiveType
  or
  t.(RefType).getAnAncestor().hasQualifiedName("java.lang", "Number")
  or
  t.(RefType)
      .hasQualifiedName("java.lang", ["String", "CharSequence", "Boolean", "Character", "Class"])
  or
  t.(RefType).hasQualifiedName("java.math", ["BigDecimal", "BigInteger"])
  or
  t.(RefType).hasQualifiedName("java.util", ["Date", "Locale"])
  or
  t.(RefType).getAnAncestor().hasQualifiedName("java.time.temporal", "Temporal")
  or
  t.(RefType).hasQualifiedName("java.net", ["URI", "URL"])
  or
  t instanceof EnumType
}

private predicate isSpringFrameworkParamType(RefType t) {
  t.getAnAncestor().hasQualifiedName("javax.servlet", ["ServletRequest", "ServletResponse"]) or
  t.getAnAncestor().hasQualifiedName("jakarta.servlet", ["ServletRequest", "ServletResponse"]) or
  t.hasQualifiedName("javax.servlet.http", "HttpSession") or
  t.hasQualifiedName("jakarta.servlet.http", "HttpSession") or
  t.getAnAncestor()
      .hasQualifiedName("org.springframework.web.context.request",
        ["WebRequest", "NativeWebRequest"]) or
  t.hasQualifiedName("org.springframework.ui", ["Model", "ModelMap"]) or
  t.getAnAncestor().hasQualifiedName("org.springframework.validation", ["BindingResult", "Errors"]) or
  t.hasQualifiedName("org.springframework.web.bind.support", "SessionStatus") or
  t.hasQualifiedName("org.springframework.web.util", "UriComponentsBuilder") or
  t.getAnAncestor().hasQualifiedName("org.springframework.web.multipart", "MultipartFile") or
  t.getAnAncestor().hasQualifiedName("org.springframework.http", ["HttpEntity", "HttpMethod"]) or
  t.getAnAncestor().hasQualifiedName("java.security", "Principal") or
  t.getAnAncestor().hasQualifiedName("java.io", ["InputStream", "OutputStream", "Reader", "Writer"]) or
  t.getAnAncestor().hasQualifiedName("java.util", ["Collection", "Map"])
}

private predicate isSpringNonBindingAnnotated(Parameter p) {
  p.hasAnnotation("org.springframework.web.bind.annotation",
    [
      "RequestParam", "PathVariable", "RequestBody", "RequestHeader", "CookieValue",
      "MatrixVariable", "SessionAttribute", "RequestAttribute", "RequestPart"
    ])
}

private predicate isBindablePOJOParam(Parameter p) {
  p.hasAnnotation("org.springframework.web.bind.annotation", "ModelAttribute")
  or
  not isSpringNonBindingAnnotated(p) and
  not isSimpleValueType(p.getType()) and
  not p.getType() instanceof Array and
  not isSpringFrameworkParamType(p.getType().(RefType))
}

private predicate isBinderProtectionCall(MethodCall call) {
  call.getMethod().hasName(["setDisallowedFields", "setAllowedFields"]) and
  call.getMethod()
      .getDeclaringType()
      .getAnAncestor()
      .hasQualifiedName("org.springframework.validation", "DataBinder")
}

private predicate isProtectingInitBinder(Method m) {
  m.hasAnnotation("org.springframework.web.bind.annotation", "InitBinder") and
  exists(MethodCall call |
    call.getEnclosingCallable() = m and
    isBinderProtectionCall(call)
  )
}

private predicate isProtectedByInitBinder(Class controller) {
  exists(Method m |
    m.getDeclaringType() = controller.getAnAncestor() and
    isProtectingInitBinder(m)
  )
  or
  exists(Class advice, Method m |
    advice.hasAnnotation("org.springframework.web.bind.annotation", "ControllerAdvice") and
    m.getDeclaringType() = advice and
    isProtectingInitBinder(m)
  )
}

private predicate isSpringMvcController(Class c) {
  c.hasAnnotation("org.springframework.stereotype", "Controller") or
  c.hasAnnotation("org.springframework.web.bind.annotation", "RestController")
}

private predicate isHandlerMapping(Method m) {
  m.hasAnnotation("org.springframework.web.bind.annotation",
    ["RequestMapping", "GetMapping", "PostMapping", "PutMapping", "DeleteMapping", "PatchMapping"])
}

from Method handler, Parameter p
where
  isSpringMvcController(handler.getDeclaringType()) and
  isHandlerMapping(handler) and
  p = handler.getAParameter() and
  isBindablePOJOParam(p) and
  not isProtectedByInitBinder(handler.getDeclaringType())
select handler, "GHSA-36p3-wjmg-h94x"
