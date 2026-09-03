/**
 * @name GHSA-735f-pc8j-v9w8 reachability
 * @description Untrusted data reaches a protobuf parse entrypoint. Parsing nested groups as unknown fields can create unbounded recursion that exhausts the stack (StackOverflowError), a denial-of-service (CVE-2024-7254).
 * @kind path-problem
 * @id java/reachability/ghsa-735f-pc8j-v9w8
 * @severity warning
 */

import java
import semmle.code.java.dataflow.TaintTracking
import ReachabilityLib

private predicate isProtobufParserMethod(Method method) {
  method.hasName(["parseFrom", "parseDelimitedFrom"]) and
  exists(RefType supertype |
    supertype = method.getDeclaringType().getASupertype*() and
    (
      supertype.getSourceDeclaration().hasQualifiedName("com.google.protobuf", "GeneratedMessageV3")
      or
      supertype
          .getSourceDeclaration()
          .hasQualifiedName("com.google.protobuf", "GeneratedMessageLite")
      or
      supertype.getSourceDeclaration().hasQualifiedName("com.google.protobuf", "AbstractParser")
      or
      supertype.getSourceDeclaration().hasQualifiedName("com.google.protobuf", "Parser")
    )
  )
}

module Ghsa735fpc8jv9w8Config implements DataFlow::ConfigSig {
  predicate isSource(DataFlow::Node source) { isReachabilitySource(source) }

  predicate isSink(DataFlow::Node sink) {
    exists(MethodCall call |
      (
        isProtobufParserMethod(call.getMethod())
        or
        call.getMethod().getDeclaringType().hasQualifiedName("com.google.protobuf", "TextFormat") and
        call.getMethod().hasName(["parse", "merge"])
        or
        call.getMethod()
            .getDeclaringType()
            .hasQualifiedName("com.google.protobuf", "CodedInputStream") and
        call.getMethod().hasName("newInstance")
      ) and
      sink.asExpr() = call.getAnArgument()
    )
  }
}

module Ghsa735fpc8jv9w8Flow = TaintTracking::Global<Ghsa735fpc8jv9w8Config>;

import Ghsa735fpc8jv9w8Flow::PathGraph

from Ghsa735fpc8jv9w8Flow::PathNode source, Ghsa735fpc8jv9w8Flow::PathNode sink
where Ghsa735fpc8jv9w8Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-735f-pc8j-v9w8"
