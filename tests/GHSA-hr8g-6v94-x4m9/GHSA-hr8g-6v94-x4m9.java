package verify.ghsa_hr8g_6v94_x4m9;

import java.security.cert.X509CertSelector;
import javax.security.auth.x500.X500Principal;

class TP1_SetSubjectTaintedBytes {
    public void run() throws Exception {
        String input = System.getenv("SUBJECT_DN");
        X509CertSelector selector = new X509CertSelector();
        selector.setSubject(input.getBytes());
    }
}

class TP2_SetIssuerTaintedPrincipal {
    public void run() {
        String input = System.getenv("ISSUER_DN");
        X500Principal principal = new X500Principal(input);
        X509CertSelector selector = new X509CertSelector();
        selector.setIssuer(principal);
    }
}

class TN1_SetSubjectConstantName {
    public void run() {
        X500Principal principal = new X500Principal("CN=test");
        X509CertSelector selector = new X509CertSelector();
        selector.setSubject(principal);
    }
}

class TN2_UntrustedInputNeverSetOnSelector {
    public void run() {
        String input = System.getenv("SUBJECT_DN");
        System.out.println("Got: " + input);
    }
}
