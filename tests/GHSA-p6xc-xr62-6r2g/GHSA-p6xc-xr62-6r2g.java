package verify.ghsa_p6xc_xr62_6r2g;

import java.util.HashMap;
import java.util.Map;
import org.apache.logging.log4j.ThreadContext;
import org.slf4j.MDC;

class TP1_MdcPutUntrustedInput {
    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        MDC.put("requestId", input);
    }
}

class TP2_ThreadContextPutUntrustedInput {
    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        ThreadContext.put("userId", input);
    }
}

class TP3_ThreadContextPutAllTaintedMap {
    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        Map<String, String> ctx = new HashMap<>();
        ctx.put("session", input);
        ThreadContext.putAll(ctx);
    }
}

class TP4_MdcSetContextMapTaintedMap {
    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        Map<String, String> ctx = new HashMap<>();
        ctx.put("session", input);
        MDC.setContextMap(ctx);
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

class TN4_MdcSetContextMapConstantOnly {
    public void run() {
        Map<String, String> ctx = new HashMap<>();
        ctx.put("env", "production");
        MDC.setContextMap(ctx);
    }
}
