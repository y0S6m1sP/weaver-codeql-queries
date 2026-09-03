package verify.ghsa_5x3r_wrvg_rp6q;

import io.netty.channel.ChannelInboundHandlerAdapter;
import io.netty.handler.codec.http.HttpServerCodec;
import io.netty.handler.codec.http2.Http2FrameCodec;
import io.netty.handler.codec.http2.Http2FrameCodecBuilder;
import io.netty.handler.codec.http2.Http2MultiplexCodec;
import io.netty.handler.codec.http2.Http2MultiplexCodecBuilder;
import io.netty.handler.codec.http2.HttpToHttp2ConnectionHandler;
import io.netty.handler.codec.http2.HttpToHttp2ConnectionHandlerBuilder;

class TP1_Http2FrameCodecBuilder {
    public void run() {
        Http2FrameCodec codec = Http2FrameCodecBuilder.forServer().build();
        System.out.println(codec);
    }
}

class TP2_HttpToHttp2ConnectionHandlerBuilder {
    public void run() {
        HttpToHttp2ConnectionHandler handler = new HttpToHttp2ConnectionHandlerBuilder().build();
        System.out.println(handler);
    }
}

class TP3_Http2MultiplexCodecBuilder {
    public void run() {
        Http2MultiplexCodec codec =
            Http2MultiplexCodecBuilder.forServer(new ChannelInboundHandlerAdapter()).build();
        System.out.println(codec);
    }
}

class TN1_BuilderWithoutBuild {
    public void run() {
        Http2FrameCodecBuilder builder = Http2FrameCodecBuilder.forServer();
        System.out.println(builder);
    }
}

class TN2_HttpServerCodec {
    public void run() {
        HttpServerCodec codec = new HttpServerCodec();
        System.out.println(codec);
    }
}

class TN3_MaxConcurrentStreamsSet {
    public void run() {
        Http2FrameCodecBuilder builder = Http2FrameCodecBuilder.forServer();
        builder.initialSettings().maxConcurrentStreams(100);
        Http2FrameCodec codec = builder.build();
        System.out.println(codec);
    }
}
