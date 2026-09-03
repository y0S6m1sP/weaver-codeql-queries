package verify.ghsa_4h8f_2wvx_gg5w;

import org.bouncycastle.jce.provider.BouncyCastleProvider;
import org.bouncycastle.jsse.provider.BouncyCastleJsseProvider;

class TP1_ConstructJsseProvider {
    public void run() {
        BouncyCastleJsseProvider provider = new BouncyCastleJsseProvider();
        System.out.println(provider.getName());
    }
}

class TP2_ConstructJsseProviderWithFipsFlag {
    public void run() {
        BouncyCastleJsseProvider provider = new BouncyCastleJsseProvider(true);
        System.out.println(provider.getName());
    }
}

class TN1_ConstructCryptoProvider {
    public void run() {
        BouncyCastleProvider provider = new BouncyCastleProvider();
        System.out.println(provider.getName());
    }
}

class TN2_NoConstruction {
    public void run(BouncyCastleJsseProvider provider) {
        System.out.println(provider.getName());
    }
}
