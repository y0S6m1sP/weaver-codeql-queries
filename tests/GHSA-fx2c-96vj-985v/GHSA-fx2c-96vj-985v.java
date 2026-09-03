package verify.ghsa_fx2c_96vj_985v;

import io.netty.handler.codec.haproxy.HAProxyMessageDecoder;

class TP1_DefaultDecoder {
    public void run() {
        HAProxyMessageDecoder decoder = new HAProxyMessageDecoder();
        System.out.println(decoder);
    }
}

class TP2_NonZeroMaxTlvSize {
    public void run() {
        HAProxyMessageDecoder decoder = new HAProxyMessageDecoder(64);
        System.out.println(decoder);
    }
}

class TN1_MaxTlvSizeZero {
    public void run() {
        HAProxyMessageDecoder decoder = new HAProxyMessageDecoder(0);
        System.out.println(decoder);
    }
}

class TN2_MaxTlvSizeZeroWithFailFast {
    public void run() {
        HAProxyMessageDecoder decoder = new HAProxyMessageDecoder(0, true);
        System.out.println(decoder);
    }
}
