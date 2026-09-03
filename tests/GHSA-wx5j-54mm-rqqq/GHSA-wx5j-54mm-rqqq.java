package verify.ghsa_wx5j_54mm_rqqq;

import io.netty.handler.codec.http.DefaultHttpHeaders;
import io.netty.handler.codec.http.HttpHeaders;

class TP1_TaintedHeaderNameAdd {
    public void run() {
        String headerName = System.getenv("UNTRUST_HEADER_NAME");
        HttpHeaders headers = new DefaultHttpHeaders();
        headers.add(headerName, "value");
        System.out.println(headers);
    }
}

class TP2_TaintedHeaderNameSet {
    public void run() {
        String headerName = System.getenv("UNTRUST_HEADER_NAME");
        HttpHeaders headers = new DefaultHttpHeaders();
        headers.set(headerName, "value");
        System.out.println(headers);
    }
}

class TP3_TaintedHeaderNameConcreteHeadersType {
    public void run() {
        String headerName = System.getenv("UNTRUST_HEADER_NAME");
        DefaultHttpHeaders headers = new DefaultHttpHeaders();
        headers.add(headerName, "value");
        System.out.println(headers);
    }
}

class TN1_ConstantHeaderName {
    public void run() {
        String headerValue = System.getenv("UNTRUST_HEADER_VALUE");
        HttpHeaders headers = new DefaultHttpHeaders();
        headers.add("X-Custom-Header", headerValue);
        System.out.println(headers);
    }
}

class TN2_UntrustedInputNeverUsedAsHeaderName {
    public void run() {
        String input = System.getenv("UNTRUST_HEADER_NAME");
        System.out.println("Got: " + input);
    }
}
