package verify.ghsa_2rmj_mq67_h97g;

import java.time.Instant;
import org.springframework.web.context.request.WebRequest;
import org.springframework.web.server.ServerWebExchange;

class TP1_WebRequestCheckNotModifiedString {
    public void run(WebRequest webRequest) {
        webRequest.checkNotModified("\"abc123\"");
    }
}

class TP2_ServerWebExchangeCheckNotModifiedStringInstant {
    public void run(ServerWebExchange exchange) {
        exchange.checkNotModified("\"abc123\"", Instant.now());
    }
}

class TN1_WebRequestCheckNotModifiedLong {
    public void run(WebRequest webRequest) {
        webRequest.checkNotModified(1234567890L);
    }
}

class TN2_ServerWebExchangeCheckNotModifiedInstant {
    public void run(ServerWebExchange exchange) {
        exchange.checkNotModified(Instant.now());
    }
}
