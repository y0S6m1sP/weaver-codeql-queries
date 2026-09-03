package verify.ghsa_mg83_c7gq_rv5c;

import org.springframework.security.crypto.argon2.Argon2PasswordEncoder;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

class TP1_TaintedPasswordEncode {
    public void run() {
        String rawPassword = System.getenv("UNTRUST_PASSWORD");
        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        String hash = encoder.encode(rawPassword);
        System.out.println(hash);
    }
}

class TP2_TaintedPasswordMatches {
    public void run(String storedHash) {
        String rawPassword = System.getenv("UNTRUST_PASSWORD");
        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        boolean ok = encoder.matches(rawPassword, storedHash);
        System.out.println(ok);
    }
}

class TN1_TaintedHashNotPassword {
    public void run() {
        String storedHash = System.getenv("STORED_HASH");
        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
        boolean ok = encoder.matches("fixed-password", storedHash);
        System.out.println(ok);
    }
}

class TN2_ArgonEncoderNotBCrypt {
    public void run() {
        String rawPassword = System.getenv("UNTRUST_PASSWORD");
        Argon2PasswordEncoder encoder = new Argon2PasswordEncoder(16, 32, 1, 4096, 3);
        String hash = encoder.encode(rawPassword);
        System.out.println(hash);
    }
}
