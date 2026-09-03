package verify.ghsa_hmr7_m48g_48f6;

import org.eclipse.jetty.http.HttpFields;
import org.eclipse.jetty.http.HttpParser;
import org.eclipse.jetty.server.HttpConfiguration;
import org.eclipse.jetty.server.HttpConnectionFactory;

class TP1_NewHttpParser {
    public void run(HttpParser.RequestHandler handler) {
        HttpParser parser = new HttpParser(handler);
        System.out.println(parser);
    }
}

class TP2_NewHttpConnectionFactoryWithConfig {
    public void run() {
        HttpConfiguration config = new HttpConfiguration();
        HttpConnectionFactory factory = new HttpConnectionFactory(config);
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
