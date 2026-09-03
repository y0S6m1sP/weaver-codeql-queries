package verify.ghsa_57rv_r2g8_2cj3;

import io.netty.handler.codec.http.HttpClientCodec;
import io.netty.handler.codec.http.HttpRequestDecoder;
import io.netty.handler.codec.http.HttpResponseDecoder;

class TP1_HttpClientCodec {
    public void run() {
        HttpClientCodec codec = new HttpClientCodec();
        System.out.println(codec);
    }
}

class TN1_HttpRequestDecoder {
    public void run() {
        HttpRequestDecoder decoder = new HttpRequestDecoder();
        System.out.println(decoder);
    }
}

class TN2_BareHttpResponseDecoder {
    public void run() {
        HttpResponseDecoder decoder = new HttpResponseDecoder();
        System.out.println(decoder);
    }
}
