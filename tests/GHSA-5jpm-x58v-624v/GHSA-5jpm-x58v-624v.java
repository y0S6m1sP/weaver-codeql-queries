package verify.ghsa_5jpm_x58v_624v;

import io.netty.handler.codec.http.DefaultHttpRequest;
import io.netty.handler.codec.http.HttpMethod;
import io.netty.handler.codec.http.HttpRequest;
import io.netty.handler.codec.http.HttpVersion;
import io.netty.handler.codec.http.QueryStringDecoder;
import io.netty.handler.codec.http.multipart.DefaultHttpDataFactory;
import io.netty.handler.codec.http.multipart.HttpPostRequestDecoder;

class TP1_HttpPostRequestDecoderSimple {
    public void run() {
        HttpRequest request = new DefaultHttpRequest(HttpVersion.HTTP_1_1, HttpMethod.POST, "/upload");
        HttpPostRequestDecoder decoder = new HttpPostRequestDecoder(request);
        System.out.println(decoder);
    }
}

class TP2_HttpPostRequestDecoderWithFactory {
    public void run() {
        HttpRequest request = new DefaultHttpRequest(HttpVersion.HTTP_1_1, HttpMethod.POST, "/upload");
        HttpPostRequestDecoder decoder =
            new HttpPostRequestDecoder(new DefaultHttpDataFactory(false), request);
        System.out.println(decoder);
    }
}

class TN1_QueryStringDecoder {
    public void run() {
        QueryStringDecoder decoder = new QueryStringDecoder("/path?a=1&b=2");
        System.out.println(decoder);
    }
}
