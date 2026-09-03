package verify.ghsa_wwpq_f5c3_7hvx;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import org.springframework.boot.system.ApplicationTemp;

class TP1_ApplicationTempGetDir {
    public File run() {
        ApplicationTemp temp = new ApplicationTemp();
        return temp.getDir();
    }
}

class TP2_ApplicationTempGetDirNamed {
    public File run() {
        ApplicationTemp temp = new ApplicationTemp();
        return temp.getDir("cache");
    }
}

class TN1_StandardTempDir {
    public File run() throws IOException {
        return Files.createTempDirectory("app").toFile();
    }
}

class TN2_OwnApplicationTempClass {
    static class ApplicationTemp {
        File getDir() {
            return new File("build/tmp");
        }
    }

    public File run() {
        ApplicationTemp temp = new ApplicationTemp();
        return temp.getDir();
    }
}
