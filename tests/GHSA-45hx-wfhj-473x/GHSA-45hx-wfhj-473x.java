package verify.ghsa_45hx_wfhj_473x;

import java.io.IOException;
import java.net.ServerSocket;
import org.h2.server.web.WebServlet;
import org.h2.tools.Server;

class TP1_CreateWebServer {
    public void run() throws java.sql.SQLException {
        Server server = Server.createWebServer("-webPort", "8082");
        System.out.println(server);
    }
}

class TP2_NewWebServlet {
    public void run() {
        WebServlet servlet = new WebServlet();
        System.out.println(servlet);
    }
}

class TN1_UnrelatedServerClass {
    public void run() throws IOException {
        ServerSocket socket = new ServerSocket(8082);
        System.out.println(socket);
    }
}
