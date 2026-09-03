package verify.ghsa_p47f_322f_whfh;

import ch.qos.logback.classic.LoggerContext;
import ch.qos.logback.classic.net.SimpleSocketServer;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

class TP1_SimpleSocketServer {
    public void run() {
        LoggerContext context = new LoggerContext();
        SimpleSocketServer server = new SimpleSocketServer(context, 6000);
        server.start();
    }
}

class TN1_NoSocketServerBuilt {
    private static final Logger logger = LoggerFactory.getLogger(TN1_NoSocketServerBuilt.class);

    public void run() {
        logger.info("Application started");
    }
}
