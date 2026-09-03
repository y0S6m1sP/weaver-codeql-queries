package verify.ghsa_g8m5_722r_8whq;

import org.eclipse.jetty.server.handler.HandlerWrapper;
import org.eclipse.jetty.server.handler.ThreadLimitHandler;

class TP1_NoArgConstructor {
    public void run() {
        ThreadLimitHandler handler = new ThreadLimitHandler();
        System.out.println(handler);
    }
}

class TP2_HeaderNameConstructor {
    public void run() {
        ThreadLimitHandler handler = new ThreadLimitHandler("X-Forwarded-For");
        System.out.println(handler);
    }
}

class TN1_UnrelatedHandlerWrapper {
    public void run() {
        HandlerWrapper handler = new HandlerWrapper();
        System.out.println(handler);
    }
}

class TN2_ThreadLimitHandlerUsedAsTypeOnly {
    public void run(ThreadLimitHandler handler) {
        System.out.println(handler.isEnabled());
    }
}
