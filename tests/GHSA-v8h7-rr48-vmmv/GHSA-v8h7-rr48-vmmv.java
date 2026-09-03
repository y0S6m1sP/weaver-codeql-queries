package verify.ghsa_v8h7_rr48_vmmv;

import io.netty.handler.codec.http.DefaultHttpRequest;
import io.netty.handler.codec.http.HttpMethod;
import io.netty.handler.codec.http.HttpRequest;
import io.netty.handler.codec.http.HttpVersion;

class TP1_TaintedSetUri {
    public void run() {
        String uri = System.getenv("UNTRUST_URI");
        HttpRequest request = new DefaultHttpRequest(HttpVersion.HTTP_1_1, HttpMethod.GET, "/health");
        request.setUri(uri);
        System.out.println(request);
    }
}

class TP2_TaintedSetUriConcreteRequestType {
    public void run() {
        String uri = System.getenv("UNTRUST_URI");
        DefaultHttpRequest request = new DefaultHttpRequest(HttpVersion.HTTP_1_1, HttpMethod.GET, "/health");
        request.setUri(uri);
        System.out.println(request);
    }
}

class TN1_ConstantSetUri {
    public void run() {
        HttpRequest request = new DefaultHttpRequest(HttpVersion.HTTP_1_1, HttpMethod.GET, "/health");
        request.setUri("/health/live");
        System.out.println(request);
    }
}

class TN2_TaintedUriOnlyViaConstructor {
    public void run() {
        String uri = System.getenv("UNTRUST_URI");
        HttpRequest request = new DefaultHttpRequest(HttpVersion.HTTP_1_1, HttpMethod.GET, uri);
        System.out.println(request);
    }
}
