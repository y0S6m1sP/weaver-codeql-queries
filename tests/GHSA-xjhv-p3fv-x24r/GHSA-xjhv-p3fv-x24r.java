package verify.ghsa_xjhv_p3fv_x24r;

import java.nio.file.Path;
import java.nio.file.Paths;
import reactor.netty.http.server.HttpServer;

class TP1_ServeDirectory {
    public HttpServer run() {
        return HttpServer.create()
            .route(routes -> routes.directory("/static", Paths.get("/var/www/static")));
    }
}

class TN1_OwnRoutesClassSameMethodName {
    static class HttpServerRoutes {
        HttpServerRoutes directory(String uri, Path dir) {
            return this;
        }
    }

    public HttpServerRoutes run() {
        HttpServerRoutes routes = new HttpServerRoutes();
        return routes.directory("/static", Path.of("/var/www/static"));
    }
}

class TN2_DifferentMethodOnRealRoutes {
    public HttpServer run() {
        return HttpServer.create()
            .route(routes -> routes.file("/static/logo.png", Paths.get("/var/www/logo.png")));
    }
}
