package verify.ghsa_c653_97m9_rcg9;

import io.netty.handler.ssl.SslContextBuilder;
import java.net.Socket;
import java.security.cert.CertificateException;
import java.security.cert.X509Certificate;
import javax.net.ssl.SSLEngine;
import javax.net.ssl.TrustManagerFactory;
import javax.net.ssl.X509ExtendedTrustManager;
import javax.net.ssl.X509TrustManager;

class TP1_PlainX509TrustManager {
    static class PlainTrustManager implements X509TrustManager {
        public void checkClientTrusted(X509Certificate[] chain, String authType) throws CertificateException {
        }

        public void checkServerTrusted(X509Certificate[] chain, String authType) throws CertificateException {
        }

        public X509Certificate[] getAcceptedIssuers() {
            return new X509Certificate[0];
        }
    }

    public void run() throws Exception {
        SslContextBuilder builder = SslContextBuilder.forClient().trustManager(new PlainTrustManager());
        System.out.println(builder);
    }
}

class TN1_X509ExtendedTrustManager {
    static class ExtendedTrustManager extends X509ExtendedTrustManager {
        public void checkClientTrusted(X509Certificate[] chain, String authType, Socket socket) {
        }

        public void checkServerTrusted(X509Certificate[] chain, String authType, Socket socket) {
        }

        public void checkClientTrusted(X509Certificate[] chain, String authType, SSLEngine engine) {
        }

        public void checkServerTrusted(X509Certificate[] chain, String authType, SSLEngine engine) {
        }

        public void checkClientTrusted(X509Certificate[] chain, String authType) throws CertificateException {
        }

        public void checkServerTrusted(X509Certificate[] chain, String authType) throws CertificateException {
        }

        public X509Certificate[] getAcceptedIssuers() {
            return new X509Certificate[0];
        }
    }

    public void run() {
        SslContextBuilder builder = SslContextBuilder.forClient().trustManager(new ExtendedTrustManager());
        System.out.println(builder);
    }
}

class TN2_TrustManagerFactoryOverload {
    public void run() throws Exception {
        TrustManagerFactory factory = TrustManagerFactory.getInstance(TrustManagerFactory.getDefaultAlgorithm());
        SslContextBuilder builder = SslContextBuilder.forClient().trustManager(factory);
        System.out.println(builder);
    }
}
