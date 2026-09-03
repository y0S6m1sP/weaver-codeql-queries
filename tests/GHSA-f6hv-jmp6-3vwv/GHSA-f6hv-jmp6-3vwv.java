package verify.ghsa_f6hv_jmp6_3vwv;

import io.netty.handler.codec.http.HttpContentCompressor;
import io.netty.handler.codec.http.HttpContentDecompressor;
import io.netty.handler.codec.http.HttpRequestDecoder;
import io.netty.handler.codec.http2.DefaultHttp2Connection;
import io.netty.handler.codec.http2.DelegatingDecompressorFrameListener;
import io.netty.handler.codec.http2.Http2Connection;
import io.netty.handler.codec.http2.Http2EventAdapter;

class TP1_HttpContentDecompressor {
    public void run() {
        HttpContentDecompressor decompressor = new HttpContentDecompressor();
        System.out.println(decompressor);
    }
}

class TP2_DelegatingDecompressorFrameListener {
    public void run() {
        Http2Connection connection = new DefaultHttp2Connection(false);
        DelegatingDecompressorFrameListener listener =
            new DelegatingDecompressorFrameListener(connection, new Http2EventAdapter());
        System.out.println(listener);
    }
}

class TN1_HttpContentCompressor {
    public void run() {
        HttpContentCompressor compressor = new HttpContentCompressor();
        System.out.println(compressor);
    }
}

class TN2_HttpRequestDecoder {
    public void run() {
        HttpRequestDecoder decoder = new HttpRequestDecoder();
        System.out.println(decoder);
    }
}
