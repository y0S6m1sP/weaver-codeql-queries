package verify.ghsa_7g24_qg88_p43q;

import org.jose4j.jwa.AlgorithmFactoryFactory;
import org.jose4j.jwe.JsonWebEncryption;
import org.jose4j.jwe.KeyManagementAlgorithmIdentifiers;
import org.jose4j.jwe.Pbes2HmacShaWithAesKeyWrapAlgorithm;
import org.jose4j.jwx.HeaderParameterNames;
import org.jose4j.lang.InvalidAlgorithmException;

class TP1_JsonWebEncryptionSetHeaderLowIterationCount {
    public void run() {
        JsonWebEncryption jwe = new JsonWebEncryption();
        jwe.setHeader(HeaderParameterNames.PBES2_ITERATION_COUNT, 918);
    }
}

class TP2_Pbes2SetDefaultIterationCountLongLiteral {
    public void run() throws InvalidAlgorithmException {
        Pbes2HmacShaWithAesKeyWrapAlgorithm alg = (Pbes2HmacShaWithAesKeyWrapAlgorithm) AlgorithmFactoryFactory
            .getInstance()
            .getJweKeyManagementAlgorithmFactory()
            .getAlgorithm(KeyManagementAlgorithmIdentifiers.PBES2_HS256_A128KW);
        alg.setDefaultIterationCount(500L);
    }
}

class TN1_JsonWebEncryptionSetHeaderSafeIterationCount {
    public void run() {
        JsonWebEncryption jwe = new JsonWebEncryption();
        jwe.setHeader(HeaderParameterNames.PBES2_ITERATION_COUNT, 1000);
    }
}

class TN2_Pbes2SetDefaultIterationCountSafeValue {
    public void run() throws InvalidAlgorithmException {
        Pbes2HmacShaWithAesKeyWrapAlgorithm alg = (Pbes2HmacShaWithAesKeyWrapAlgorithm) AlgorithmFactoryFactory
            .getInstance()
            .getJweKeyManagementAlgorithmFactory()
            .getAlgorithm(KeyManagementAlgorithmIdentifiers.PBES2_HS256_A128KW);
        alg.setDefaultIterationCount(8192L);
    }
}

class TN3_JsonWebEncryptionSetHeaderDifferentKey {
    public void run() {
        JsonWebEncryption jwe = new JsonWebEncryption();
        jwe.setHeader("cty", 5);
    }
}
