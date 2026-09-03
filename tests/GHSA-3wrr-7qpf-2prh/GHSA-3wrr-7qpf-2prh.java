package verify.ghsa_3wrr_7qpf_2prh;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ObjectNode;
import java.io.IOException;

class TP1_ReadTreeThenToString {
    public void run() throws IOException {
        String input = System.getenv("UNTRUST_INPUT");
        ObjectMapper mapper = new ObjectMapper();
        JsonNode node = mapper.readTree(input);
        System.out.println(node.toString());
    }
}

class TP2_ReadValueThenToString {
    public void run() throws IOException {
        String input = System.getenv("UNTRUST_INPUT");
        ObjectMapper mapper = new ObjectMapper();
        JsonNode node = mapper.readValue(input, JsonNode.class);
        String rendered = node.toString();
        System.out.println(rendered);
    }
}

class TN1_DirectlyBuiltNodeToString {
    public void run() {
        ObjectMapper mapper = new ObjectMapper();
        ObjectNode node = mapper.createObjectNode();
        node.put("status", "ok");
        System.out.println(node.toString());
    }
}

class TN2_ReadTreeNeverToString {
    public void run() throws IOException {
        String input = System.getenv("UNTRUST_INPUT");
        ObjectMapper mapper = new ObjectMapper();
        JsonNode node = mapper.readTree(input);
        int size = node.size();
        System.out.println(size);
    }
}
