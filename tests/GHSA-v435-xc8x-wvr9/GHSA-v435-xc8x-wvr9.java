package verify.ghsa_v435_xc8x_wvr9;

import java.security.PrivateKey;
import org.bouncycastle.tls.Certificate;
import org.bouncycastle.tls.SignatureAndHashAlgorithm;
import org.bouncycastle.tls.crypto.TlsCryptoParameters;
import org.bouncycastle.tls.crypto.impl.jcajce.JcaDefaultTlsCredentialedSigner;
import org.bouncycastle.tls.crypto.impl.jcajce.JcaTlsCrypto;
import org.bouncycastle.tls.crypto.impl.jcajce.JceDefaultTlsCredentialedDecryptor;

class TP1_ConstructDecryptor {
    public void run(JcaTlsCrypto crypto, Certificate certificate, PrivateKey privateKey) {
        JceDefaultTlsCredentialedDecryptor decryptor =
            new JceDefaultTlsCredentialedDecryptor(crypto, certificate, privateKey);
        System.out.println(decryptor);
    }
}

class TN1_ConstructSignerInstead {
    public void run(TlsCryptoParameters params, JcaTlsCrypto crypto, PrivateKey privateKey, Certificate certificate,
            SignatureAndHashAlgorithm algorithm) {
        JcaDefaultTlsCredentialedSigner signer =
            new JcaDefaultTlsCredentialedSigner(params, crypto, privateKey, certificate, algorithm);
        System.out.println(signer);
    }
}

class TN2_NoConstruction {
    public void run(JceDefaultTlsCredentialedDecryptor decryptor) {
        System.out.println(decryptor.getCertificate());
    }
}
