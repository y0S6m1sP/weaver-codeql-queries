/**
 * @name GHSA-hh26-6xwr-ggv7 reachability
 * @description A class field of type MultipartFile or Part can be bound by Spring data binding, and repeated introspection of its underlying stream can exhaust resources (CVE-2022-22970).
 * @kind problem
 * @id java/reachability/ghsa-hh26-6xwr-ggv7
 * @problem.severity warning
 */

import java

private predicate isSpringMvcController(Class c) {
  c.hasAnnotation("org.springframework.stereotype", "Controller") or
  c.hasAnnotation("org.springframework.web.bind.annotation", "RestController")
}

private predicate isHandlerMapping(Method m) {
  m.hasAnnotation("org.springframework.web.bind.annotation",
    ["RequestMapping", "GetMapping", "PostMapping", "PutMapping", "DeleteMapping", "PatchMapping"])
}

private predicate isSpringNonBindingAnnotated(Parameter p) {
  p.hasAnnotation("org.springframework.web.bind.annotation",
    [
      "RequestParam", "PathVariable", "RequestBody", "RequestHeader", "CookieValue",
      "MatrixVariable", "SessionAttribute", "RequestAttribute", "RequestPart"
    ])
}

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

private predicate isBindableCommandObjectParam(Parameter p) {
  p.hasAnnotation("org.springframework.web.bind.annotation", "ModelAttribute")
  or
  not isSpringNonBindingAnnotated(p) and
  not isSimpleValueType(p.getType()) and
  not p.getType() instanceof Array
}

private predicate isReachableAsBindableParamType(RefType t) {
  exists(Method handler, Parameter p |
    isSpringMvcController(handler.getDeclaringType()) and
    isHandlerMapping(handler) and
    p = handler.getAParameter() and
    isBindableCommandObjectParam(p) and
    p.getType() = t
  )
}

from Field f
where
  (
    f.getType()
        .(RefType)
        .getSourceDeclaration()
        .hasQualifiedName("org.springframework.web.multipart", "MultipartFile")
    or
    f.getType().(RefType).getSourceDeclaration().hasQualifiedName("javax.servlet.http", "Part")
    or
    f.getType().(RefType).getSourceDeclaration().hasQualifiedName("jakarta.servlet.http", "Part")
  ) and
  isReachableAsBindableParamType(f.getDeclaringType())
select f, "GHSA-hh26-6xwr-ggv7"
