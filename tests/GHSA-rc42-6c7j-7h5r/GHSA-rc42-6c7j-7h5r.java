package verify.ghsa_rc42_6c7j_7h5r;

import org.springframework.security.web.server.util.matcher.ServerWebExchangeMatcher;
import org.springframework.security.web.util.matcher.RequestMatcher;

class TP1_EndpointRequestToServlet {
    public RequestMatcher matcher() {
        return org.springframework.boot.actuate.autoconfigure.security.servlet.EndpointRequest.to("health");
    }
}

class TP2_EndpointRequestToReactive {
    public ServerWebExchangeMatcher matcher() {
        return org.springframework.boot.actuate.autoconfigure.security.reactive.EndpointRequest.to("health");
    }
}

class TN1_EndpointRequestToAnyEndpoint {
    public RequestMatcher matcher() {
        return org.springframework.boot.actuate.autoconfigure.security.servlet.EndpointRequest.toAnyEndpoint();
    }
}

class TN2_EndpointRequestToLinks {
    public RequestMatcher matcher() {
        return org.springframework.boot.actuate.autoconfigure.security.servlet.EndpointRequest.toLinks();
    }
}
