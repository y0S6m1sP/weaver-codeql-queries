package verify.ghsa_wf8f_6423_gfxg;

import com.fasterxml.jackson.core.JsonFactory;
import com.fasterxml.jackson.core.JsonParser;
import java.io.IOException;
import java.io.InputStream;

class TP1_CreateParserByteArrayOffsetLen {
    public void run(byte[] pooledBuffer, int offset, int len) throws IOException {
        JsonFactory factory = new JsonFactory();
        JsonParser parser = factory.createParser(pooledBuffer, offset, len);
        parser.nextToken();
    }
}

class TN1_CreateParserByteArrayOnly {
    public void run(byte[] data) throws IOException {
        JsonFactory factory = new JsonFactory();
        JsonParser parser = factory.createParser(data);
        parser.nextToken();
    }
}

class TN2_CreateParserInputStream {
    public void run(InputStream in) throws IOException {
        JsonFactory factory = new JsonFactory();
        JsonParser parser = factory.createParser(in);
        parser.nextToken();
    }
}
