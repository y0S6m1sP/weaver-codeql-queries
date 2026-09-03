import java
import semmle.code.java.dataflow.DataFlow
import semmle.code.java.dataflow.FlowSources

predicate isReachabilitySource(DataFlow::Node source) {
  source instanceof ActiveThreatModelSource
  or
  source instanceof RemoteFlowSource
  or
  exists(MethodCall call |
    call.getMethod().getDeclaringType().hasQualifiedName("java.util", "Scanner") and
    call.getMethod()
        .hasName([
            "nextLine", "next", "nextInt", "nextLong", "nextDouble", "nextFloat", "nextBoolean"
          ]) and
    source.asExpr() = call
  )
  or
  exists(MethodCall call |
    call.getMethod().getDeclaringType().hasQualifiedName("java.lang", "System") and
    call.getMethod().hasName(["getenv", "getProperty"]) and
    source.asExpr() = call
  )
  or
  exists(Parameter p |
    p.getCallable().(Method).hasName("main") and
    p.getType().(Array).getElementType().(RefType).hasQualifiedName("java.lang", "String") and
    source.asParameter() = p
  )
  or
  exists(MethodCall call |
    call.getMethod().getDeclaringType().hasQualifiedName("java.io", "BufferedReader") and
    call.getMethod().hasName(["readLine", "read"]) and
    source.asExpr() = call
  )
  or
  exists(MethodCall call |
    call.getMethod().getDeclaringType().hasQualifiedName("java.util", "Properties") and
    call.getMethod().hasName("getProperty") and
    source.asExpr() = call
  )
}
