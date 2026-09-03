package verify.ghsa_c2gf_v879_257j;

import io.netty.handler.codec.http.HttpContentDecompressor;
import io.netty.handler.codec.http2.DefaultHttp2Connection;
import io.netty.handler.codec.http2.DelegatingDecompressorFrameListener;
import io.netty.handler.codec.http2.Http2Connection;
import io.netty.handler.codec.http2.Http2EventAdapter;
import io.netty.handler.codec.http2.Http2FrameListener;

class TP1_DelegatingDecompressorFrameListener {
    public void run() {
        Http2Connection connection = new DefaultHttp2Connection(false);
        DelegatingDecompressorFrameListener listener =
            new DelegatingDecompressorFrameListener(connection, new Http2EventAdapter());
        System.out.println(listener);
    }
}

class TP2_StrictConstructorOverload {
    public void run() {
        Http2Connection connection = new DefaultHttp2Connection(false);
        DelegatingDecompressorFrameListener listener =
            new DelegatingDecompressorFrameListener(connection, new Http2EventAdapter(), true);
        System.out.println(listener);
    }
}

class TN1_PlainHttp2EventAdapter {
    public void run() {
        Http2FrameListener listener = new Http2EventAdapter();
        System.out.println(listener);
    }
}

class TN2_HttpContentDecompressor {
    public void run() {
        HttpContentDecompressor decompressor = new HttpContentDecompressor();
        System.out.println(decompressor);
    }
}
