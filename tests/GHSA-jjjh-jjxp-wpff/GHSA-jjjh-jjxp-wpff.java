package verify.ghsa_jjjh_jjxp_wpff;

import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.io.IOException;

class TP1_UnwrapEnabledTaintedReadValue {
    public void run() throws IOException {
        ObjectMapper mapper = new ObjectMapper();
        mapper.enable(DeserializationFeature.UNWRAP_SINGLE_VALUE_ARRAYS);
        String input = System.getenv("UNTRUST_INPUT");
        Object result = mapper.readValue(input, Object.class);
        System.out.println(result);
    }
}

class TP2_UnwrapConfiguredTaintedReadTree {
    public void run() throws IOException {
        ObjectMapper mapper = new ObjectMapper();
        mapper.configure(DeserializationFeature.UNWRAP_SINGLE_VALUE_ARRAYS, true);
        String input = System.getenv("UNTRUST_INPUT");
        JsonNode node = mapper.readTree(input);
        System.out.println(node);
    }
}

class TN1_TaintedReadValueNoFeatureEnabled {
    public void run() throws IOException {
        ObjectMapper mapper = new ObjectMapper();
        String input = System.getenv("UNTRUST_INPUT");
        Object result = mapper.readValue(input, Object.class);
        System.out.println(result);
    }
}

class TN2_FeatureEnabledConstantInput {
    public void run() throws IOException {
        ObjectMapper mapper = new ObjectMapper();
        mapper.enable(DeserializationFeature.UNWRAP_SINGLE_VALUE_ARRAYS);
        Object result = mapper.readValue("[1]", Object.class);
        System.out.println(result);
    }
}
