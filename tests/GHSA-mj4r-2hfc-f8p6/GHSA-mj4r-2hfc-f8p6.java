package verify.ghsa_mj4r_2hfc_f8p6;

import io.netty.handler.codec.compression.Lz4FrameDecoder;
import io.netty.handler.codec.compression.SnappyFrameDecoder;
import io.netty.handler.codec.http.HttpContentDecompressor;

class TP1_NoArgConstructor {
    public void run() {
        Lz4FrameDecoder decoder = new Lz4FrameDecoder();
        System.out.println(decoder);
    }
}

class TP2_ValidateChecksumsArgument {
    public void run() {
        Lz4FrameDecoder decoder = new Lz4FrameDecoder(true);
        System.out.println(decoder);
    }
}

class TN1_SnappyFrameDecoder {
    public void run() {
        SnappyFrameDecoder decoder = new SnappyFrameDecoder();
        System.out.println(decoder);
    }
}

class TN2_HttpContentDecompressor {
    public void run() {
        HttpContentDecompressor decompressor = new HttpContentDecompressor();
        System.out.println(decompressor);
    }
}
