package verify.ghsa_pqr6_cmr2_h8hf;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.Scanner;
import org.xerial.snappy.BitShuffle;
import org.xerial.snappy.BitShuffleType;

class TP1_TaintedContentIntArrayShuffle {
    public byte[] run() throws IOException {
        Scanner scanner = new Scanner(System.in);
        int[] values = new int[5];
        for (int i = 0; i < values.length; i++) {
            values[i] = scanner.nextInt();
        }
        return BitShuffle.shuffle(values);
    }
}

class TN1_TaintedByteBufferOverloadExcluded {
    public int run() throws IOException {
        String tainted = System.getenv("PAYLOAD");
        ByteBuffer in = ByteBuffer.wrap(tainted.getBytes());
        ByteBuffer out = ByteBuffer.allocate(in.capacity());
        return BitShuffle.shuffle(in, BitShuffleType.INT, out);
    }
}

class TN2_TaintedLengthOnlyArrayNotFlagged {
    public byte[] run() throws IOException {
        int taintedLength = Integer.parseInt(System.getenv("ARRAY_LENGTH"));
        int[] values = new int[taintedLength];
        return BitShuffle.shuffle(values);
    }
}
