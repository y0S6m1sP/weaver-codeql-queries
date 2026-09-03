package verify.ghsa_3p8m_j85q_pgmj;

import io.netty.buffer.ByteBuf;
import io.netty.channel.ChannelHandlerContext;
import io.netty.handler.codec.ByteToMessageDecoder;
import io.netty.handler.codec.compression.BrotliDecoder;
import io.netty.handler.codec.compression.JZlibDecoder;
import io.netty.handler.codec.compression.JdkZlibDecoder;
import io.netty.handler.codec.compression.SnappyFrameDecoder;
import io.netty.handler.codec.compression.ZstdDecoder;
import java.util.List;

class TP1_BrotliDecoder {
    public void run() {
        BrotliDecoder decoder = new BrotliDecoder();
        System.out.println(decoder);
    }
}

class TP2_JZlibDecoder {
    public void run() {
        JZlibDecoder decoder = new JZlibDecoder();
        System.out.println(decoder);
    }
}

class TP3_JdkZlibDecoder {
    public void run() {
        JdkZlibDecoder decoder = new JdkZlibDecoder();
        System.out.println(decoder);
    }
}

class TP4_ZstdDecoder {
    public void run() {
        ZstdDecoder decoder = new ZstdDecoder();
        System.out.println(decoder);
    }
}

class TN1_SnappyFrameDecoder {
    public void run() {
        SnappyFrameDecoder decoder = new SnappyFrameDecoder();
        System.out.println(decoder);
    }
}

class TN2_PlainByteToMessageDecoder extends ByteToMessageDecoder {
    @Override
    protected void decode(ChannelHandlerContext ctx, ByteBuf in, List<Object> out) {
        out.add(in.readBytes(in.readableBytes()));
    }

    public void run() {
        TN2_PlainByteToMessageDecoder decoder = new TN2_PlainByteToMessageDecoder();
        System.out.println(decoder);
    }
}
