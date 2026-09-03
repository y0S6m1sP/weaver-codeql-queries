package verify.ghsa_3677_xxcr_wjqv;

import org.jose4j.jwt.consumer.InvalidJwtException;
import org.jose4j.jwt.consumer.JwtConsumer;
import org.jose4j.jwt.consumer.JwtConsumerBuilder;
import org.jose4j.jwx.JsonWebStructure;
import org.jose4j.lang.JoseException;

class TP1_FromCompactSerializationTaintedInput {
    public void run() throws JoseException {
        String token = System.getenv("JWT_TOKEN");
        JsonWebStructure jws = JsonWebStructure.fromCompactSerialization(token);
        System.out.println(jws);
    }
}

class TP2_JwtConsumerProcessTaintedInput {
    public void run() throws InvalidJwtException {
        String token = System.getenv("JWT_TOKEN");
        JwtConsumer consumer = new JwtConsumerBuilder()
            .setSkipAllValidators()
            .setSkipSignatureVerification()
            .build();
        consumer.process(token);
    }
}

class TN1_TaintedInputNeverParsed {
    public void run() {
        String token = System.getenv("JWT_TOKEN");
        System.out.println("Got token: " + token);
    }
}

class TN2_ConstantTokenProcessed {
    public void run() throws InvalidJwtException {
        JwtConsumer consumer = new JwtConsumerBuilder()
            .setSkipAllValidators()
            .setSkipSignatureVerification()
            .build();
        consumer.process("eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiIxMjM0NTY3ODkwIn0.dummy");
    }
}
