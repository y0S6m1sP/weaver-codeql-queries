package verify.ghsa_72hv_8253_57qq;

import com.fasterxml.jackson.core.JsonFactory;
import com.fasterxml.jackson.core.JsonParser;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.io.IOException;

class TP1_CreateNonBlockingByteArrayParser {
    public JsonParser build() throws IOException {
        JsonFactory factory = new JsonFactory();
        return factory.createNonBlockingByteArrayParser();
    }
}

class TP2_CreateNonBlockingByteBufferParser {
    public JsonParser build() throws IOException {
        JsonFactory factory = new JsonFactory();
        return factory.createNonBlockingByteBufferParser();
    }
}

class TN1_NormalBlockingParser {
    public JsonParser build() throws IOException {
        JsonFactory factory = new JsonFactory();
        return factory.createParser("{\"a\":1}");
    }
}

class TN2_ObjectMapperOnly {
    public void run() {
        ObjectMapper mapper = new ObjectMapper();
        System.out.println(mapper);
    }
}
