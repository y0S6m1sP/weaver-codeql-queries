package verify.ghsa_84h7_rjj3_6jx4;

import io.netty.handler.codec.http.DefaultFullHttpRequest;
import io.netty.handler.codec.http.DefaultHttpRequest;
import io.netty.handler.codec.http.HttpMethod;
import io.netty.handler.codec.http.HttpVersion;

class TP1_TaintedUriIntoDefaultHttpRequest {
    public void run() {
        String uri = System.getenv("UNTRUST_URI");
        DefaultHttpRequest request = new DefaultHttpRequest(HttpVersion.HTTP_1_1, HttpMethod.GET, uri);
        System.out.println(request);
    }
}

class TP2_TaintedUriIntoDefaultFullHttpRequest {
    public void run() {
        String uri = System.getenv("UNTRUST_URI");
        DefaultFullHttpRequest request =
            new DefaultFullHttpRequest(HttpVersion.HTTP_1_1, HttpMethod.GET, uri);
        System.out.println(request);
    }
}

class TN1_ConstantUri {
    public void run() {
        DefaultHttpRequest request =
            new DefaultHttpRequest(HttpVersion.HTTP_1_1, HttpMethod.GET, "/health");
        System.out.println(request);
    }
}

class TN2_TaintedUriOnlyViaSetUri {
    public void run() {
        String uri = System.getenv("UNTRUST_URI");
        DefaultHttpRequest request =
            new DefaultHttpRequest(HttpVersion.HTTP_1_1, HttpMethod.GET, "/health");
        request.setUri(uri);
        System.out.println(request);
    }
}
