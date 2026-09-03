package verify.ghsa_7rjr_3q55_vv33;

import java.util.HashMap;
import java.util.Map;
import org.apache.logging.log4j.ThreadContext;
import org.slf4j.MDC;

class TP1_SLF4J_MdcPutUntrustedInput {
    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        MDC.put("requestId", input);
    }
}

class TP2_Log4j_ThreadContextPutUntrustedInput {
    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        ThreadContext.put("userId", input);
    }
}

class TP3_MdcPutAllTaintedMap {
    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        Map<String, String> ctx = new HashMap<>();
        ctx.put("session", input);
        ThreadContext.putAll(ctx);
    }
}

class TN1_MdcPutConstantValue {
    public void run() {
        MDC.put("env", "production");
        MDC.put("version", "1.0.0");
    }
}

class TN2_InputNotInMdc {
    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        System.out.println("Processing: " + input);
        MDC.put("status", "active");
    }
}

class TN3_ThreadContextPushExcluded {
    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        ThreadContext.push(input);
    }
}
