package verify.ghsa_4wrc_f8pq_fpqp;

import org.springframework.remoting.httpinvoker.HttpInvokerProxyFactoryBean;
import org.springframework.remoting.httpinvoker.HttpInvokerServiceExporter;

class TP1_NewHttpInvokerServiceExporter {
    public HttpInvokerServiceExporter build() {
        return new HttpInvokerServiceExporter();
    }
}

class TN1_HttpInvokerProxyFactoryBean {
    public HttpInvokerProxyFactoryBean build() {
        return new HttpInvokerProxyFactoryBean();
    }
}

class TN2_CustomClassSameName {
    static class HttpInvokerServiceExporter {
        HttpInvokerServiceExporter() {
        }
    }

    public HttpInvokerServiceExporter build() {
        return new HttpInvokerServiceExporter();
    }
}
