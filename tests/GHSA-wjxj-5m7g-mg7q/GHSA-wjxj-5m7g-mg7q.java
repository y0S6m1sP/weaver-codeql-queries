package verify.ghsa_wjxj_5m7g_mg7q;

import java.io.Reader;
import java.io.StringReader;
import org.bouncycastle.openssl.PEMParser;

class TP1_PemParserTaintedReader {
    public void run() throws Exception {
        String input = System.getenv("PEM_TEXT");
        Reader reader = new StringReader(input);
        PEMParser parser = new PEMParser(reader);
        Object obj = parser.readObject();
        System.out.println(obj);
    }
}

class TN1_PemParserConstantReader {
    private static final String FIXED_PEM = "-----BEGIN CERTIFICATE-----\n-----END CERTIFICATE-----\n";

    public void run() throws Exception {
        Reader reader = new StringReader(FIXED_PEM);
        PEMParser parser = new PEMParser(reader);
        Object obj = parser.readObject();
        System.out.println(obj);
    }
}

class TN2_UntrustedInputNeverParsed {
    public void run() {
        String input = System.getenv("PEM_TEXT");
        System.out.println("Got: " + input);
    }
}
