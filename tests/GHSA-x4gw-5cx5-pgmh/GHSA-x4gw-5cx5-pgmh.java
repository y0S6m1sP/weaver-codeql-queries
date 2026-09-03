package verify.ghsa_x4gw_5cx5_pgmh;

import io.netty.channel.ChannelInboundHandlerAdapter;
import io.netty.handler.ssl.SniHandler;
import io.netty.handler.ssl.SslContext;
import io.netty.util.Mapping;

class TP1_SniHandlerOneArg {
    public void run() {
        Mapping<String, SslContext> mapping = name -> null;
        SniHandler handler = new SniHandler(mapping);
        System.out.println(handler);
    }
}

class TP2_SniHandlerTimeoutOnly {
    public void run() {
        Mapping<String, SslContext> mapping = name -> null;
        SniHandler handler = new SniHandler(mapping, 5000L);
        System.out.println(handler);
    }
}

class TP3_SniHandlerZeroLength {
    public void run() {
        Mapping<String, SslContext> mapping = name -> null;
        SniHandler handler = new SniHandler(mapping, 0, 5000L);
        System.out.println(handler);
    }
}

class TN1_SniHandlerWithLimit {
    public void run() {
        Mapping<String, SslContext> mapping = name -> null;
        SniHandler handler = new SniHandler(mapping, 16384, 5000L);
        System.out.println(handler);
    }
}

class TN2_UnrelatedHandler {
    public void run() {
        ChannelInboundHandlerAdapter handler = new ChannelInboundHandlerAdapter();
        System.out.println(handler);
    }
}
