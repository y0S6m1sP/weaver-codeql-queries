package verify.ghsa_4cx2_fc23_5wg6;

import java.io.ByteArrayInputStream;
import java.security.cert.CertPath;
import java.security.cert.CertificateFactory;
import java.security.cert.PKIXParameters;
import org.bouncycastle.x509.PKIXCertPathReviewer;

class TP1_ReviewerConstructorTaintedCertPath {
    public void run(PKIXParameters params) throws Exception {
        String input = System.getenv("CERT_PATH_BYTES");
        CertificateFactory cf = CertificateFactory.getInstance("X.509");
        CertPath path = cf.generateCertPath(new ByteArrayInputStream(input.getBytes()));
        PKIXCertPathReviewer reviewer = new PKIXCertPathReviewer(path, params);
        System.out.println(reviewer);
    }
}

class TP2_ReviewerInitTaintedCertPath {
    public void run(PKIXParameters params) throws Exception {
        String input = System.getenv("CERT_PATH_BYTES");
        CertificateFactory cf = CertificateFactory.getInstance("X.509");
        CertPath path = cf.generateCertPath(new ByteArrayInputStream(input.getBytes()));
        PKIXCertPathReviewer reviewer = new PKIXCertPathReviewer();
        reviewer.init(path, params);
    }
}

class TN1_ReviewerConstantCertPath {
    private static final byte[] FIXED_CERT_BYTES = new byte[]{0x30, 0x03, 0x02, 0x01, 0x00};

    public void run(PKIXParameters params) throws Exception {
        CertificateFactory cf = CertificateFactory.getInstance("X.509");
        CertPath path = cf.generateCertPath(new ByteArrayInputStream(FIXED_CERT_BYTES));
        PKIXCertPathReviewer reviewer = new PKIXCertPathReviewer(path, params);
        System.out.println(reviewer);
    }
}

class TN2_UntrustedInputNeverBuildsCertPath {
    public void run() {
        String input = System.getenv("CERT_PATH_BYTES");
        System.out.println("Got: " + input);
    }
}
