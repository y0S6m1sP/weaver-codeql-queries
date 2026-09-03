package verify.ghsa_grg4_wf29_r9vv;

import io.netty.channel.ChannelPipeline;
import io.netty.channel.embedded.EmbeddedChannel;
import io.netty.handler.codec.compression.Bzip2Decoder;
import io.netty.handler.codec.compression.Lz4FrameDecoder;
import io.netty.handler.codec.http.HttpContentDecompressor;

class TP1_NoArgConstructor {
    public void run() {
        Bzip2Decoder decoder = new Bzip2Decoder();
        System.out.println(decoder);
    }
}

class TP2_AddedToPipeline {
    public void run() {
        EmbeddedChannel channel = new EmbeddedChannel();
        ChannelPipeline pipeline = channel.pipeline();
        pipeline.addLast(new Bzip2Decoder());
    }
}

class TN1_Lz4FrameDecoder {
    public void run() {
        Lz4FrameDecoder decoder = new Lz4FrameDecoder();
        System.out.println(decoder);
    }
}

class TN2_HttpContentDecompressor {
    public void run() {
        HttpContentDecompressor decompressor = new HttpContentDecompressor();
        System.out.println(decompressor);
    }
}
