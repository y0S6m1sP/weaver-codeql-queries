package verify.ghsa_q4rv_gq96_w7c5;

import org.eclipse.jetty.server.handler.gzip.GzipHandler;

class TP1_PositiveLiteralBufferSize {
    public void run() {
        GzipHandler handler = new GzipHandler();
        handler.setInflateBufferSize(2048);
        System.out.println(handler);
    }
}

class TP2_VariableBufferSizeNotProvablySafe {
    public void run(int size) {
        GzipHandler handler = new GzipHandler();
        handler.setInflateBufferSize(size);
        System.out.println(handler);
    }
}

class TN1_ZeroLiteralBufferSize {
    public void run() {
        GzipHandler handler = new GzipHandler();
        handler.setInflateBufferSize(0);
        System.out.println(handler);
    }
}

class TN2_NegativeLiteralBufferSize {
    public void run() {
        GzipHandler handler = new GzipHandler();
        handler.setInflateBufferSize(-1);
        System.out.println(handler);
    }
}
