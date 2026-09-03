/**
 * @name GHSA-h4h5-3hr4-j3g2 reachability
 * @description Untrusted data reaches a protobuf parse entrypoint. Parsing input that repeats a non-repeated embedded-message field, mixed with repeated/unknown fields, can cause long garbage-collection pauses, a denial-of-service (CVE-2022-3171).
 * @kind path-problem
 * @id java/reachability/ghsa-h4h5-3hr4-j3g2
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

module Ghsah4h53hr4j3g2Config implements DataFlow::ConfigSig {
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

module Ghsah4h53hr4j3g2Flow = TaintTracking::Global<Ghsah4h53hr4j3g2Config>;

import Ghsah4h53hr4j3g2Flow::PathGraph

from Ghsah4h53hr4j3g2Flow::PathNode source, Ghsah4h53hr4j3g2Flow::PathNode sink
where Ghsah4h53hr4j3g2Flow::flowPath(source, sink)
select sink.getNode(), source, sink, "GHSA-h4h5-3hr4-j3g2"
