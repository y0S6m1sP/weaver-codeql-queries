package verify.ghsa_q24v_hpg3_v3jp;

import java.util.function.Function;
import reactor.netty.http.HttpProtocol;
import reactor.netty.http.server.HttpServer;

class TP1_MetricsEnabledFunction {
    public HttpServer run() {
        HttpServer server = HttpServer.create();
        return server.metrics(true, uriTagValue -> uriTagValue);
    }
}

class TN1_OwnClassSameMethodName {
    static class HttpServer {
        HttpServer metrics(boolean enable, Function<String, String> uriMapping) {
            return this;
        }
    }

    public HttpServer run() {
        HttpServer server = new HttpServer();
        return server.metrics(true, uriTagValue -> uriTagValue);
    }
}

class TN2_DifferentMethodOnRealHttpServer {
    public HttpServer run() {
        HttpServer server = HttpServer.create();
        return server.protocol(HttpProtocol.HTTP11);
    }
}
