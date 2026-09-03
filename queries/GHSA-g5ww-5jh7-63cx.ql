/**
 * @name GHSA-g5ww-5jh7-63cx reachability
 * @description Untrusted data reaches a protobuf parse entrypoint. Text-format input that repeats a non-repeated embedded-message field, mixed with repeated/unknown fields, can cause long garbage-collection pauses, a denial-of-service (CVE-2022-3509).
 * @kind path-problem
 * @id java/reachability/ghsa-g5ww-5jh7-63cx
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

module Ghsag5ww5jh763cxConfig implements DataFlow::ConfigSig {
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

module Ghsag5ww5jh763cxFlow = TaintTracking::Global<Ghsag5ww5jh763cxConfig>;

import Ghsag5ww5jh763cxFlow::PathGraph

from Ghsag5ww5jh763cxFlow::PathNode source, Ghsag5ww5jh763cxFlow::PathNode sink
where Ghsag5ww5jh763cxFlow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-g5ww-5jh7-63cx"
