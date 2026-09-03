package verify.ghsa_57j2_w4cx_62h2;

import com.fasterxml.jackson.databind.ObjectMapper;
import java.io.IOException;

class TP1_TaintedReadValue {
    public void run() throws IOException {
        String input = System.getenv("UNTRUST_INPUT");
        ObjectMapper mapper = new ObjectMapper();
        Object result = mapper.readValue(input, Object.class);
        System.out.println(result);
    }
}

class TN1_ConstantReadValue {
    public void run() throws IOException {
        ObjectMapper mapper = new ObjectMapper();
        Object result = mapper.readValue("{\"a\":1}", Object.class);
        System.out.println(result);
    }
}

class TN2_UntrustedInputNeverParsed {
    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        System.out.println("Got: " + input);
    }
}
