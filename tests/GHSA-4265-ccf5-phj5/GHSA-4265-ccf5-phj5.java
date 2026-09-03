package verify.ghsa_4265_ccf5_phj5;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.util.zip.GZIPInputStream;
import org.apache.commons.compress.compressors.pack200.Pack200CompressorInputStream;

class TP1_TaintedInputStreamToPack200 {
    public void run() throws IOException {
        String input = System.getenv("UNTRUST_INPUT");
        byte[] bytes = input.getBytes();
        Pack200CompressorInputStream in = new Pack200CompressorInputStream(new ByteArrayInputStream(bytes));
        in.close();
    }
}

class TN1_TaintedInputStreamToUnrelatedStream {
    public void run() throws IOException {
        String input = System.getenv("UNTRUST_INPUT");
        byte[] bytes = input.getBytes();
        GZIPInputStream in = new GZIPInputStream(new ByteArrayInputStream(bytes));
        in.close();
    }
}
