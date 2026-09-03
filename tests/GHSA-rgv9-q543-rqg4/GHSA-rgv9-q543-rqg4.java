package verify.ghsa_rgv9_q543_rqg4;

import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.ObjectReader;
import java.io.IOException;

class TP1_UnwrapWithTaintedReadValue {
    public void run() throws IOException {
        ObjectMapper mapper = new ObjectMapper();
        ObjectReader reader = mapper.readerFor(Object.class).with(DeserializationFeature.UNWRAP_SINGLE_VALUE_ARRAYS);
        String input = System.getenv("UNTRUST_INPUT");
        Object result = reader.readValue(input);
        System.out.println(result);
    }
}

class TP2_UnwrapWithFeaturesTaintedReadTree {
    public void run() throws IOException {
        ObjectMapper mapper = new ObjectMapper();
        ObjectReader reader = mapper.reader().withFeatures(DeserializationFeature.UNWRAP_SINGLE_VALUE_ARRAYS);
        String input = System.getenv("UNTRUST_INPUT");
        JsonNode node = reader.readTree(input);
        System.out.println(node);
    }
}

class TN1_TaintedReadTreeNoFeatureEnabled {
    public void run() throws IOException {
        ObjectMapper mapper = new ObjectMapper();
        String input = System.getenv("UNTRUST_INPUT");
        JsonNode node = mapper.readTree(input);
        System.out.println(node);
    }
}

class TN2_FeatureEnabledConstantInput {
    public void run() throws IOException {
        ObjectMapper mapper = new ObjectMapper();
        ObjectReader reader = mapper.readerFor(Object.class).with(DeserializationFeature.UNWRAP_SINGLE_VALUE_ARRAYS);
        Object result = reader.readValue("[1]");
        System.out.println(result);
    }
}
