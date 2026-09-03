package verify.ghsa_4g9r_vxhx_9pgx;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.util.zip.GZIPInputStream;
import org.apache.commons.compress.archivers.ArchiveException;
import org.apache.commons.compress.archivers.dump.DumpArchiveInputStream;

class TP1_TaintedInputStreamToDumpArchive {
    public void run() throws ArchiveException, java.io.IOException {
        String input = System.getenv("UNTRUST_INPUT");
        byte[] bytes = input.getBytes();
        DumpArchiveInputStream in = new DumpArchiveInputStream(new ByteArrayInputStream(bytes));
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
