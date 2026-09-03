package verify.ghsa_3cqm_mf7h_prrj;

import java.io.IOException;
import java.net.HttpURLConnection;
import java.net.URL;
import okhttp3.OkHttpClient;

class TP1_NewOkHttpClient {
    public OkHttpClient run() {
        return new OkHttpClient();
    }
}

class TP2_BuilderBuild {
    public OkHttpClient run() {
        return new OkHttpClient.Builder().build();
    }
}

class TN1_JdkHttpUrlConnection {
    public HttpURLConnection run() throws IOException {
        URL url = new URL("https://example.com/");
        return (HttpURLConnection) url.openConnection();
    }
}
