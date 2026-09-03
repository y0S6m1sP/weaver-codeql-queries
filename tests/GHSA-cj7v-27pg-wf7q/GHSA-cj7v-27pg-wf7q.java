package verify.ghsa_cj7v_27pg_wf7q;

import org.eclipse.jetty.http.HttpURI;

class TP1_ConstructorWithTaintedString {
    public void run() {
        String url = System.getenv("TARGET_URL");
        HttpURI uri = new HttpURI(url);
        System.out.println(uri.getHost());
    }
}

class TP2_ParseTaintedString {
    public void run() {
        String url = System.getenv("TARGET_URL");
        HttpURI uri = new HttpURI();
        uri.parse(url);
        System.out.println(uri.getHost());
    }
}

class TN1_ConstructorWithLiteralString {
    public void run() {
        HttpURI uri = new HttpURI("http://example.com/path");
        System.out.println(uri.getHost());
    }
}

class TN2_TaintedStringNeverReachesHttpURI {
    public void run() {
        String url = System.getenv("TARGET_URL");
        System.out.println(url);
    }
}
