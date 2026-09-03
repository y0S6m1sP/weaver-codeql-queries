package verify.ghsa_vmq6_5m68_f53m;

import ch.qos.logback.classic.net.SocketReceiver;
import ch.qos.logback.classic.net.server.ServerSocketReceiver;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

class TP1_ServerSocketReceiver {
    public void run() {
        ServerSocketReceiver receiver = new ServerSocketReceiver();
        receiver.setPort(6000);
    }
}

class TP2_SocketReceiver {
    public void run() {
        SocketReceiver receiver = new SocketReceiver();
        receiver.setRemoteHost("localhost");
        receiver.setPort(6000);
    }
}

class TN1_NoReceiverBuilt {
    private static final Logger logger = LoggerFactory.getLogger(TN1_NoReceiverBuilt.class);

    public void run() {
        logger.info("Application started");
    }
}
