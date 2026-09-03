package verify.ghsa_4jrv_ppp4_jm57;

import java.io.ByteArrayInputStream;
import java.io.DataInputStream;
import java.io.IOException;
import java.io.ObjectInputStream;

class TP1_TaintedBytesToObjectInputStream {
    public void run() throws IOException {
        String input = System.getenv("UNTRUST_INPUT");
        byte[] bytes = input.getBytes();
        ObjectInputStream ois = new ObjectInputStream(new ByteArrayInputStream(bytes));
        ois.close();
    }
}

class TN1_TaintedBytesToUnrelatedStream {
    public void run() throws IOException {
        String input = System.getenv("UNTRUST_INPUT");
        byte[] bytes = input.getBytes();
        DataInputStream in = new DataInputStream(new ByteArrayInputStream(bytes));
        in.close();
    }
}
