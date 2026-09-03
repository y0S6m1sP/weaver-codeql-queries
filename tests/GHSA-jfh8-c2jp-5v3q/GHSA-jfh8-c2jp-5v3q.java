package verify.ghsa_jfh8_c2jp_5v3q;

import org.apache.logging.log4j.Level;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Marker;
import org.apache.logging.log4j.MarkerManager;
import org.slf4j.LoggerFactory;

class TP1_DirectEnvToLog {
    private static final org.apache.logging.log4j.Logger logger = LogManager.getLogger(TP1_DirectEnvToLog.class);

    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        logger.info(input);
    }
}

class TP2_IndirectEnvToLog {
    private static final org.apache.logging.log4j.Logger logger = LogManager.getLogger(TP2_IndirectEnvToLog.class);

    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        String msg = "Received: " + input;
        logger.warn(msg);
    }
}

class TP3_Slf4jFacade {
    private static final org.slf4j.Logger logger = LoggerFactory.getLogger(TP3_Slf4jFacade.class);

    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        logger.error(input);
    }
}

class TP4_MarkerMessageSink {
    private static final org.apache.logging.log4j.Logger logger = LogManager.getLogger(TP4_MarkerMessageSink.class);
    private static final Marker SECURITY = MarkerManager.getMarker("SECURITY");

    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        logger.info(SECURITY, input);
    }
}

class TP5_LevelMessageSink {
    private static final org.apache.logging.log4j.Logger logger = LogManager.getLogger(TP5_LevelMessageSink.class);

    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        logger.log(Level.INFO, input);
    }
}

class TN1_ConstantStringOnly {
    private static final org.apache.logging.log4j.Logger logger = LogManager.getLogger(TN1_ConstantStringOnly.class);

    public void run() {
        logger.info("Application started");
        logger.debug("Initialization complete");
    }
}

class TN2_InputNotLogged {
    private static final org.apache.logging.log4j.Logger logger = LogManager.getLogger(TN2_InputNotLogged.class);

    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        String processed = input.trim().toUpperCase();
        System.out.println(processed);
        logger.info("Processing complete");
    }
}

class TN3_MarkerArgNoUntrustedInput {
    private static final org.apache.logging.log4j.Logger logger = LogManager.getLogger(TN3_MarkerArgNoUntrustedInput.class);
    private static final Marker AUDIT = MarkerManager.getMarker("AUDIT");

    public void run() {
        logger.info(AUDIT, "Audit event recorded");
    }
}
