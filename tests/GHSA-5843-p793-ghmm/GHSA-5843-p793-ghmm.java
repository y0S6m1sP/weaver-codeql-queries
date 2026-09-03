package verify.ghsa_5843_p793_ghmm;

import org.springframework.web.server.ServerWebExchange;

class TP1_GetMultipartData {
    public void handle(ServerWebExchange exchange) {
        exchange.getMultipartData();
    }
}

class TN1_GetFormData {
    public void handle(ServerWebExchange exchange) {
        exchange.getFormData();
    }
}

class TN2_CustomExchangeClass {
    static class ServerWebExchange {
        Object getMultipartData() {
            return null;
        }
    }

    public void handle(ServerWebExchange exchange) {
        exchange.getMultipartData();
    }
}
