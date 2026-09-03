package verify.ghsa_jjfh_589g_3hjx;

import io.micrometer.core.instrument.Tag;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.springframework.boot.actuate.metrics.web.reactive.server.WebFluxTags;
import org.springframework.boot.actuate.metrics.web.servlet.WebMvcTags;
import org.springframework.web.server.ServerWebExchange;

class TP1_WebMvcTagsMethod {
    public Tag run(HttpServletRequest request) {
        return WebMvcTags.method(request);
    }
}

class TP2_WebFluxTagsMethod {
    public Tag run(ServerWebExchange exchange) {
        return WebFluxTags.method(exchange);
    }
}

class TN1_WebMvcTagsStatus {
    public Tag run(HttpServletResponse response) {
        return WebMvcTags.status(response);
    }
}

class TN2_OwnWebMvcTagsClass {
    static class WebMvcTags {
        static String method(String request) {
            return request;
        }
    }

    public String run(String request) {
        return WebMvcTags.method(request);
    }
}
