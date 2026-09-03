package verify.ghsa_hvcg_qmg6_jm4c;

import io.netty.handler.codec.http.HttpClientCodec;
import io.netty.handler.codec.http.HttpRequestDecoder;
import io.netty.handler.codec.http.HttpResponseDecoder;
import io.netty.handler.codec.http.HttpServerCodec;

class TP1_HttpRequestDecoder {
    public void run() {
        HttpRequestDecoder decoder = new HttpRequestDecoder();
        System.out.println(decoder);
    }
}

class TP2_HttpServerCodec {
    public void run() {
        HttpServerCodec codec = new HttpServerCodec();
        System.out.println(codec);
    }
}

class TN1_HttpResponseDecoder {
    public void run() {
        HttpResponseDecoder decoder = new HttpResponseDecoder();
        System.out.println(decoder);
    }
}

class TN2_HttpClientCodec {
    public void run() {
        HttpClientCodec codec = new HttpClientCodec();
        System.out.println(codec);
    }
}
