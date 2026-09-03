package verify.ghsa_78wr_2p64_hpwj;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import org.apache.commons.io.input.XmlStreamReader;

class TP1_TaintedInputStream {
    public XmlStreamReader run() throws IOException {
        String tainted = System.getenv("XML_DATA");
        InputStream in = new ByteArrayInputStream(tainted.getBytes());
        return new XmlStreamReader(in);
    }
}

class TN1_ConstantInputStream {
    public XmlStreamReader run() throws IOException {
        InputStream in = new ByteArrayInputStream("<?xml version=\"1.0\"?><root/>".getBytes());
        return new XmlStreamReader(in);
    }
}

class TN2_TaintedDataToUnrelatedReader {
    public InputStreamReader run() throws IOException {
        String tainted = System.getenv("XML_DATA");
        InputStream in = new ByteArrayInputStream(tainted.getBytes());
        return new InputStreamReader(in);
    }
}
