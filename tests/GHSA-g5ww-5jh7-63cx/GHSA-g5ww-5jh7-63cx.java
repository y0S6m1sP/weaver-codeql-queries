package verify.ghsa_g5ww_5jh7_63cx;

import com.google.protobuf.CodedInputStream;
import com.google.protobuf.StringValue;
import com.google.protobuf.TextFormat;

class TP1_ParseFromTaintedBytes {
    public void run() throws Exception {
        String input = System.getenv("PROTO_BYTES");
        StringValue value = StringValue.parseFrom(input.getBytes());
        System.out.println(value);
    }
}

class TP2_TextFormatMergeTainted {
    public void run() throws Exception {
        String input = System.getenv("PROTO_TEXT");
        StringValue.Builder builder = StringValue.newBuilder();
        TextFormat.merge(input, builder);
        System.out.println(builder.build());
    }
}

class TP3_CodedInputStreamNewInstanceTainted {
    public void run() {
        String input = System.getenv("PROTO_BYTES");
        CodedInputStream stream = CodedInputStream.newInstance(input.getBytes());
        System.out.println(stream);
    }
}

class TN1_ParseFromConstantBytes {
    public void run() throws Exception {
        StringValue value = StringValue.parseFrom(new byte[]{0x0a, 0x00});
        System.out.println(value);
    }
}

class TN2_UntrustedInputNeverParsed {
    public void run() {
        String input = System.getenv("PROTO_BYTES");
        System.out.println("Got: " + input);
    }
}
