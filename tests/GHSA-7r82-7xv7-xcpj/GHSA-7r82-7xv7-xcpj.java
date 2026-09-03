package verify.ghsa_7r82_7xv7_xcpj;

import java.net.URI;
import org.apache.http.HttpHost;
import org.apache.http.client.utils.URIUtils;

class TP1_TaintedUriExtractHost {
    public HttpHost run() {
        String tainted = System.getenv("TARGET_URL");
        URI uri = URI.create(tainted);
        return URIUtils.extractHost(uri);
    }
}

class TN1_ConstantUriExtractHost {
    public HttpHost run() {
        URI uri = URI.create("https://example.com/");
        return URIUtils.extractHost(uri);
    }
}
