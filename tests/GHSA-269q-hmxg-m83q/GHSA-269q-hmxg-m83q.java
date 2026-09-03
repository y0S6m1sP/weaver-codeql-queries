package verify.ghsa_269q_hmxg_m83q;

import io.netty.handler.codec.http.multipart.DefaultHttpDataFactory;
import java.nio.charset.StandardCharsets;

class TP1_NoArgConstructor {
    public void run() {
        DefaultHttpDataFactory factory = new DefaultHttpDataFactory();
        System.out.println(factory);
    }
}

class TP2_TrueLiteralArgument {
    public void run() {
        DefaultHttpDataFactory factory = new DefaultHttpDataFactory(true);
        System.out.println(factory);
    }
}

class TP3_VariableArgumentNotLiteralFalse {
    public void run(boolean useDisk) {
        DefaultHttpDataFactory factory = new DefaultHttpDataFactory(useDisk);
        System.out.println(factory);
    }
}

class TN1_FalseLiteralArgument {
    public void run() {
        DefaultHttpDataFactory factory = new DefaultHttpDataFactory(false);
        System.out.println(factory);
    }
}

class TN2_FalseLiteralWithCharsetArgument {
    public void run() {
        DefaultHttpDataFactory factory = new DefaultHttpDataFactory(false, StandardCharsets.UTF_8);
        System.out.println(factory);
    }
}
