/**
 * @name GHSA-4gg5-vx3j-xwc7 reachability
 * @description Untrusted data reaches a protobuf parse entrypoint. Parsing a message with extension fields that mix repeated and unknown fields can cause long garbage-collection pauses, a denial-of-service (CVE-2022-3510).
 * @kind path-problem
 * @id java/reachability/ghsa-4gg5-vx3j-xwc7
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

module Ghsa4gg5vx3jxwc7Config implements DataFlow::ConfigSig {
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

module Ghsa4gg5vx3jxwc7Flow = TaintTracking::Global<Ghsa4gg5vx3jxwc7Config>;

import Ghsa4gg5vx3jxwc7Flow::PathGraph

from Ghsa4gg5vx3jxwc7Flow::PathNode source, Ghsa4gg5vx3jxwc7Flow::PathNode sink
where Ghsa4gg5vx3jxwc7Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-4gg5-vx3j-xwc7"
