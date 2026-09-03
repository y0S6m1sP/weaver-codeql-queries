package verify.ghsa_269g_pwp5_87pp;

import java.io.File;
import java.io.IOException;
import org.junit.rules.TemporaryFolder;

class TP1_NewTemporaryFolder {
    public TemporaryFolder run() {
        return new TemporaryFolder();
    }
}

class TN1_PlainJavaIoFile {
    public File run() throws IOException {
        return File.createTempFile("test", ".tmp");
    }
}
