package verify.ghsa_fjpj_2g6w_x25r;

import java.io.IOException;
import org.xerial.snappy.Snappy;

class TP1_TaintedCharArrayCompress {
    public byte[] run() throws IOException {
        String tainted = System.getenv("PAYLOAD");
        char[] chars = tainted.toCharArray();
        return Snappy.compress(chars);
    }
}

class TN1_TaintedStringOverloadExcluded {
    public byte[] run() throws IOException {
        String tainted = System.getenv("PAYLOAD");
        return Snappy.compress(tainted);
    }
}

class TN2_TaintedByteArrayOverloadExcluded {
    public byte[] run() throws IOException {
        String tainted = System.getenv("PAYLOAD");
        return Snappy.compress(tainted.getBytes());
    }
}
