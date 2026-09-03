package verify.ghsa_p26g_97m4_6q7c;

import org.eclipse.jetty.server.Request;

class TP1_JavaxGetCookies {
    public void run(javax.servlet.http.HttpServletRequest request) {
        javax.servlet.http.Cookie[] cookies = request.getCookies();
        System.out.println(cookies.length);
    }
}

class TP2_JakartaGetCookies {
    public void run(jakarta.servlet.http.HttpServletRequest request) {
        jakarta.servlet.http.Cookie[] cookies = request.getCookies();
        System.out.println(cookies.length);
    }
}

class TP3_JettyRequestGetCookies {
    public void run(Request request) {
        System.out.println(request.getCookies().length);
    }
}

class TN1_UnrelatedGetCookiesMethod {
    public String[] getCookies() {
        return new String[0];
    }

    public void run() {
        String[] cookies = getCookies();
        System.out.println(cookies.length);
    }
}

class TN2_GetHeaderInstead {
    public void run(javax.servlet.http.HttpServletRequest request) {
        String cookieHeader = request.getHeader("Cookie");
        System.out.println(cookieHeader);
    }
}
