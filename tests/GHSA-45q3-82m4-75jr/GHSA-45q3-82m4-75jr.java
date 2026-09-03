package verify.ghsa_45q3_82m4_75jr;

import io.netty.handler.codec.http.DefaultHttpHeaders;
import io.netty.handler.codec.http.HttpHeaders;
import io.netty.handler.proxy.HttpProxyHandler;
import java.net.InetSocketAddress;

class TP1_TaintedHeaderValueAdd {
    public void run() {
        String headerValue = System.getenv("UNTRUST_HEADER_VALUE");
        HttpHeaders headers = new DefaultHttpHeaders();
        headers.add("X-Custom-Header", headerValue);
        HttpProxyHandler handler = new HttpProxyHandler(new InetSocketAddress("proxy.example.com", 8080), headers);
        System.out.println(handler);
    }
}

class TP2_TaintedHeaderValueSet {
    public void run() {
        String headerValue = System.getenv("UNTRUST_HEADER_VALUE");
        HttpHeaders headers = new DefaultHttpHeaders();
        headers.set("X-Custom-Header", headerValue);
        System.out.println(headers);
    }
}

class TP3_TaintedHeaderValueConcreteHeadersType {
    public void run() {
        String headerValue = System.getenv("UNTRUST_HEADER_VALUE");
        DefaultHttpHeaders headers = new DefaultHttpHeaders();
        headers.add("X-Custom-Header", headerValue);
        HttpProxyHandler handler = new HttpProxyHandler(new InetSocketAddress("proxy.example.com", 8080), headers);
        System.out.println(handler);
    }
}

class TN1_TaintedHeaderNameNotValue {
    public void run() {
        String headerName = System.getenv("UNTRUST_HEADER_NAME");
        HttpHeaders headers = new DefaultHttpHeaders();
        headers.add(headerName, "fixed-value");
        System.out.println(headers);
    }
}

class TN2_UntrustedInputNeverUsedAsHeaderValue {
    public void run() {
        String input = System.getenv("UNTRUST_HEADER_VALUE");
        System.out.println("Got: " + input);
    }
}
