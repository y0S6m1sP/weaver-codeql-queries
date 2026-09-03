package verify.ghsa_8fp4_rp6c_5gcv;

import com.linecorp.armeria.server.Server;
import com.linecorp.armeria.server.ServerBuilder;
import com.linecorp.armeria.server.file.FileService;
import java.io.File;
import java.nio.file.Path;
import java.nio.file.Paths;

class TP1_FileServiceOfFile {
    public FileService run() {
        return FileService.of(new File("/var/www/static"));
    }
}

class TP2_FileServiceOfPath {
    public FileService run() {
        Path dir = Paths.get("/var/www/static");
        return FileService.of(dir);
    }
}

class TP3_FileServiceOfClassLoaderAndPath {
    public FileService run() {
        ClassLoader classLoader = getClass().getClassLoader();
        return FileService.of(classLoader, "static");
    }
}

class TN1_UnrelatedArmeriaBuilder {
    public Server run() {
        ServerBuilder sb = Server.builder();
        sb.http(8080);
        return sb.build();
    }
}
