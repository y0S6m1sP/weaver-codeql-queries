package verify.ghsa_8xfc_gm6g_vgpv;

import java.io.ByteArrayInputStream;
import java.io.InputStream;
import java.security.cert.Certificate;
import java.security.cert.CertificateFactory;
import java.util.Collection;

class TP1_GenerateCertificateTainted {
    public void run() throws Exception {
        String input = System.getenv("CERT_BYTES");
        InputStream in = new ByteArrayInputStream(input.getBytes());
        CertificateFactory cf = CertificateFactory.getInstance("X.509");
        Certificate cert = cf.generateCertificate(in);
        System.out.println(cert);
    }
}

class TP2_GenerateCertificatesTainted {
    public void run() throws Exception {
        String input = System.getenv("CERT_BYTES");
        InputStream in = new ByteArrayInputStream(input.getBytes());
        CertificateFactory cf = CertificateFactory.getInstance("X.509");
        Collection<?> certs = cf.generateCertificates(in);
        System.out.println(certs);
    }
}

class TN1_GenerateCertificateFromResource {
    public void run() throws Exception {
        InputStream in = TN1_GenerateCertificateFromResource.class.getResourceAsStream("/fixed-cert.der");
        CertificateFactory cf = CertificateFactory.getInstance("X.509");
        Certificate cert = cf.generateCertificate(in);
        System.out.println(cert);
    }
}

class TN2_UntrustedInputNeverParsed {
    public void run() {
        String input = System.getenv("CERT_BYTES");
        System.out.println("Got: " + input);
    }
}
