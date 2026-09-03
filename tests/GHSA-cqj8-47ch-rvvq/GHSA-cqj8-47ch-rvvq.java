package verify.ghsa_cqj8_47ch_rvvq;

import java.io.File;
import java.io.IOException;
import kotlin.io.FilesKt;

class TP1_FilesKtCreateTempDir {
    public void run() {
        File dir = FilesKt.createTempDir("prefix", "suffix", null);
        System.out.println(dir);
    }
}

class TP2_FilesKtCreateTempFile {
    public void run() {
        File file = FilesKt.createTempFile("prefix", "suffix", null);
        System.out.println(file);
    }
}

class TN1_JavaIoFileCreateTempFile {
    public void run() throws IOException {
        File file = File.createTempFile("prefix", ".tmp");
        System.out.println(file);
    }
}
