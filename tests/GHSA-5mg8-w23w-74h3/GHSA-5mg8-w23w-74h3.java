package verify.ghsa_5mg8_w23w_74h3;

import com.google.common.io.Files;
import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;

class TP1_FilesCreateTempDir {
    public void run() {
        File dir = Files.createTempDir();
        System.out.println(dir);
    }
}

class TN1_JavaIoFileCreateTempFile {
    public void run() throws IOException {
        File file = File.createTempFile("prefix", ".tmp");
        System.out.println(file);
    }
}

class TN2_FilesToStringDifferentMethod {
    public void run() throws IOException {
        String content = Files.asCharSource(new File("data.txt"), StandardCharsets.UTF_8).read();
        System.out.println(content);
    }
}
