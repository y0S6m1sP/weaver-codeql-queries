package verify.ghsa_9vjp_v76f_g363;

import io.netty.handler.codec.compression.Bzip2Decoder;
import io.netty.handler.codec.compression.SnappyFrameDecoder;
import io.netty.handler.codec.http.HttpContentDecompressor;

class TP1_NoArgConstructor {
    public void run() {
        SnappyFrameDecoder decoder = new SnappyFrameDecoder();
        System.out.println(decoder);
    }
}

class TP2_ValidateChecksumsArgument {
    public void run() {
        SnappyFrameDecoder decoder = new SnappyFrameDecoder(true);
        System.out.println(decoder);
    }
}

class TN1_Bzip2Decoder {
    public void run() {
        Bzip2Decoder decoder = new Bzip2Decoder();
        System.out.println(decoder);
    }
}

class TN2_HttpContentDecompressor {
    public void run() {
        HttpContentDecompressor decompressor = new HttpContentDecompressor();
        System.out.println(decompressor);
    }
}
