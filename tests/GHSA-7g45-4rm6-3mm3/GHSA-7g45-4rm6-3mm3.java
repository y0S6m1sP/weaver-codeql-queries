package verify.ghsa_7g45_4rm6_3mm3;

import com.google.common.io.FileBackedOutputStream;
import java.io.ByteArrayOutputStream;

class TP1_FileBackedOutputStreamOneArg {
    public void run() {
        FileBackedOutputStream stream = new FileBackedOutputStream(10000);
        System.out.println(stream);
    }
}

class TP2_FileBackedOutputStreamTwoArgs {
    public void run() {
        FileBackedOutputStream stream = new FileBackedOutputStream(10000, true);
        System.out.println(stream);
    }
}

class TN1_ByteArrayOutputStream {
    public void run() {
        ByteArrayOutputStream stream = new ByteArrayOutputStream();
        System.out.println(stream);
    }
}
