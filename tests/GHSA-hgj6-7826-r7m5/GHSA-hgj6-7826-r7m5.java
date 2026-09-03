package verify.ghsa_hgj6_7826_r7m5;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.ObjectReader;
import java.io.IOException;

class TP1_TaintedObjectReaderReadValue {
    public void run() throws IOException {
        String input = System.getenv("UNTRUST_INPUT");
        ObjectMapper mapper = new ObjectMapper();
        ObjectReader reader = mapper.readerFor(Object.class);
        Object result = reader.readValue(input);
        System.out.println(result);
    }
}

class TN1_ConstantObjectReaderReadValue {
    public void run() throws IOException {
        ObjectMapper mapper = new ObjectMapper();
        ObjectReader reader = mapper.readerFor(Object.class);
        Object result = reader.readValue("{\"a\":1}");
        System.out.println(result);
    }
}

class TN2_UntrustedInputNeverParsed {
    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        System.out.println("Got: " + input);
    }
}
