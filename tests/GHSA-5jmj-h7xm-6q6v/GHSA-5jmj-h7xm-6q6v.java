package verify.ghsa_5jmj_h7xm_6q6v;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.io.IOException;

class TP1_TaintedReadTree {
    public void run() throws IOException {
        String input = System.getenv("UNTRUST_INPUT");
        ObjectMapper mapper = new ObjectMapper();
        JsonNode node = mapper.readTree(input);
        System.out.println(node);
    }
}

class TN1_ConstantReadTree {
    public void run() throws IOException {
        ObjectMapper mapper = new ObjectMapper();
        JsonNode node = mapper.readTree("{\"a\":1}");
        System.out.println(node);
    }
}

class TN2_UntrustedInputNeverParsed {
    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        System.out.println("Got: " + input);
    }
}
