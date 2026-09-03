package verify.ghsa_qh8g_58pp_2wxh;

import org.eclipse.jetty.http.HttpURI;

class TP1_ParseConnectTaintedString {
    public void run() {
        String target = System.getenv("CONNECT_TARGET");
        HttpURI uri = new HttpURI();
        uri.parseConnect(target);
        System.out.println(uri.getHost());
    }
}

class TP2_ParseRangeTaintedString {
    public void run() {
        String url = System.getenv("TARGET_URL");
        HttpURI uri = new HttpURI();
        uri.parse(url, 0, url.length());
        System.out.println(uri.getHost());
    }
}

class TN1_ParseConnectLiteralString {
    public void run() {
        HttpURI uri = new HttpURI();
        uri.parseConnect("example.com:443");
        System.out.println(uri.getHost());
    }
}

class TN2_TaintedStringNeverReachesHttpURI {
    public void run() {
        String url = System.getenv("TARGET_URL");
        System.out.println(url);
    }
}
