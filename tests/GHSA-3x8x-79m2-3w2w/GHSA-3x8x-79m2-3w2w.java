package verify.ghsa_3x8x_79m2_3w2w;

import java.io.ByteArrayInputStream;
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

class TN1_FixedBytesToObjectInputStream {
    public void run() throws IOException {
        byte[] bytes = new byte[] {1, 2, 3, 4};
        ObjectInputStream ois = new ObjectInputStream(new ByteArrayInputStream(bytes));
        ois.close();
    }
}

class TN2_UntrustedInputNeverDeserialized {
    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        System.out.println("Got: " + input);
    }
}
