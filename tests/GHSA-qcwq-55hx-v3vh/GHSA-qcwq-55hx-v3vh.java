package verify.ghsa_qcwq_55hx_v3vh;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import org.xerial.snappy.SnappyInputStream;

class TP1_TaintedSnappyInputStream {
    public SnappyInputStream run() throws IOException {
        String tainted = System.getenv("COMPRESSED_DATA");
        InputStream in = new ByteArrayInputStream(tainted.getBytes());
        return new SnappyInputStream(in);
    }
}

class TN1_OwnSnappyInputStreamClass {
    static class SnappyInputStream {
        SnappyInputStream(InputStream in) {
        }
    }

    public SnappyInputStream run() {
        String tainted = System.getenv("COMPRESSED_DATA");
        InputStream in = new ByteArrayInputStream(tainted.getBytes());
        return new SnappyInputStream(in);
    }
}

class TN2_ConstantStreamNotTainted {
    public SnappyInputStream run() throws IOException {
        String tainted = System.getenv("COMPRESSED_DATA");
        System.out.println("Ignoring untrusted input of length " + tainted.length());
        InputStream in = new ByteArrayInputStream(new byte[] {0x01, 0x02, 0x03});
        return new SnappyInputStream(in);
    }
}
