package verify.ghsa_355h_qmc2_wpwf;

import org.eclipse.jetty.http.HttpFields;
import org.eclipse.jetty.http.HttpParser;
import org.eclipse.jetty.server.HttpConnectionFactory;

class TP1_NewHttpParser {
    public void run(HttpParser.RequestHandler handler) {
        HttpParser parser = new HttpParser(handler);
        System.out.println(parser);
    }
}

class TP2_NewHttpConnectionFactory {
    public void run() {
        HttpConnectionFactory factory = new HttpConnectionFactory();
        System.out.println(factory);
    }
}

class TN1_UnrelatedHttpFields {
    public void run() {
        HttpFields fields = new HttpFields();
        System.out.println(fields);
    }
}

class TN2_HttpParserUsedAsTypeOnly {
    public void run(HttpParser parser) {
        System.out.println(parser.getState());
    }
}
