package verify.ghsa_4q2v_9p7v_3v22;

import reactor.netty.http.client.HttpClient;

class TP1_FollowRedirectBoolean {
    public HttpClient run() {
        HttpClient client = HttpClient.create();
        return client.followRedirect(true);
    }
}

class TP2_FollowRedirectBiPredicate {
    public HttpClient run() {
        HttpClient client = HttpClient.create();
        return client.followRedirect((req, resp) -> resp.status().code() == 302);
    }
}

class TN1_OwnClassSameMethodName {
    static class HttpClient {
        HttpClient followRedirect(boolean enable) {
            return this;
        }
    }

    public HttpClient run() {
        HttpClient client = new HttpClient();
        return client.followRedirect(true);
    }
}

class TN2_DifferentMethodOnRealHttpClient {
    public HttpClient run() {
        HttpClient client = HttpClient.create();
        return client.compress(true);
    }
}
