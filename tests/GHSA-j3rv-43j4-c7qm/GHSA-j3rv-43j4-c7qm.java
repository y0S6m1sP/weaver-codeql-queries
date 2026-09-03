package verify.ghsa_j3rv_43j4_c7qm;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.ObjectReader;
import java.io.IOException;

class TP1_TaintedObjectReaderReadTree {
    public void run() throws IOException {
        String input = System.getenv("UNTRUST_INPUT");
        ObjectMapper mapper = new ObjectMapper();
        ObjectReader reader = mapper.reader();
        JsonNode node = reader.readTree(input);
        System.out.println(node);
    }
}

class TN1_ConstantObjectReaderReadTree {
    public void run() throws IOException {
        ObjectMapper mapper = new ObjectMapper();
        ObjectReader reader = mapper.reader();
        JsonNode node = reader.readTree("{\"a\":1}");
        System.out.println(node);
    }
}

class TN2_UntrustedInputNeverParsed {
    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        System.out.println("Got: " + input);
    }
}
