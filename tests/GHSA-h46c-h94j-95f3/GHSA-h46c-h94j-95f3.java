package verify.ghsa_h46c_h94j_95f3;

import com.fasterxml.jackson.core.JsonFactory;
import com.fasterxml.jackson.core.JsonParser;
import java.io.IOException;

class TP1_TaintedCreateParserString {
    public void run() throws IOException {
        String input = System.getenv("UNTRUST_INPUT");
        JsonFactory factory = new JsonFactory();
        JsonParser parser = factory.createParser(input);
        parser.nextToken();
    }
}

class TN1_ConstantCreateParser {
    public void run() throws IOException {
        JsonFactory factory = new JsonFactory();
        JsonParser parser = factory.createParser("{\"a\":1}");
        parser.nextToken();
    }
}

class TN2_UntrustedInputNeverParsed {
    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        System.out.println("Got: " + input);
    }
}
