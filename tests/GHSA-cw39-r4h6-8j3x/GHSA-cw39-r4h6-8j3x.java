package verify.ghsa_cw39_r4h6_8j3x;

import java.io.ByteArrayInputStream;
import java.io.DataInputStream;
import org.msgpack.core.MessagePack;
import org.msgpack.core.MessageUnpacker;

class TP1_TaintedInputStreamToUnpacker {
    public void run() throws Exception {
        String input = System.getenv("UNTRUST_INPUT");
        byte[] bytes = input.getBytes();
        MessageUnpacker unpacker = MessagePack.newDefaultUnpacker(new ByteArrayInputStream(bytes));
        unpacker.close();
    }
}

class TP2_TaintedBytesToUnpacker {
    public void run() throws Exception {
        String input = System.getenv("UNTRUST_INPUT");
        byte[] bytes = input.getBytes();
        MessageUnpacker unpacker = MessagePack.newDefaultUnpacker(bytes);
        unpacker.close();
    }
}

class TN1_TaintedBytesToUnrelatedClass {
    public void run() throws Exception {
        String input = System.getenv("UNTRUST_INPUT");
        byte[] bytes = input.getBytes();
        DataInputStream in = new DataInputStream(new ByteArrayInputStream(bytes));
        in.close();
    }
}
