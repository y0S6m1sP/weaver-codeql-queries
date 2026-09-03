package verify.ghsa_wjpw_4j6x_6rwh;

import org.eclipse.jetty.http.HttpURI;

class TP1_ParseRequestTargetTaintedUri {
    public void run() {
        String uriString = System.getenv("REQUEST_URI");
        HttpURI uri = new HttpURI();
        uri.parseRequestTarget("GET", uriString);
        System.out.println(uri.getHost());
    }
}

class TP2_ConstructorWithTaintedString {
    public void run() {
        String url = System.getenv("TARGET_URL");
        HttpURI uri = new HttpURI(url);
        System.out.println(uri.getHost());
    }
}

class TN1_ParseRequestTargetTaintedMethodOnly {
    public void run() {
        String method = System.getenv("HTTP_METHOD");
        HttpURI uri = new HttpURI();
        uri.parseRequestTarget(method, "/fixed/path");
        System.out.println(uri.getPath());
    }
}

class TN2_TaintedStringNeverReachesHttpURI {
    public void run() {
        String url = System.getenv("TARGET_URL");
        System.out.println(url);
    }
}
