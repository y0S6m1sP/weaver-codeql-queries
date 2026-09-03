package verify.ghsa_cm33_6792_r9fm;

import io.netty.handler.codec.dns.DefaultDnsQuestion;
import io.netty.handler.codec.dns.DnsRecordType;

class TP1_TaintedHostnameTwoArgConstructor {
    public void run() {
        String hostname = System.getenv("UNTRUST_HOSTNAME");
        DefaultDnsQuestion question = new DefaultDnsQuestion(hostname, DnsRecordType.A);
        System.out.println(question);
    }
}

class TP2_TaintedHostnameThreeArgConstructor {
    public void run() {
        String hostname = System.getenv("UNTRUST_HOSTNAME");
        DefaultDnsQuestion question = new DefaultDnsQuestion(hostname, DnsRecordType.A, 1);
        System.out.println(question);
    }
}

class TN1_ConstantHostname {
    public void run() {
        String note = System.getenv("UNTRUST_NOTE");
        DefaultDnsQuestion question = new DefaultDnsQuestion("example.com", DnsRecordType.A);
        System.out.println(question + " " + note);
    }
}

class TN2_TaintedDnsClassArgumentNotName {
    public void run() throws Exception {
        int dnsClass = Integer.parseInt(System.getenv("UNTRUST_DNS_CLASS"));
        DefaultDnsQuestion question = new DefaultDnsQuestion("example.com", DnsRecordType.A, dnsClass);
        System.out.println(question);
    }
}

class TN3_UntrustedInputNeverUsedAsHostname {
    public void run() {
        String hostname = System.getenv("UNTRUST_HOSTNAME");
        System.out.println("Got: " + hostname);
    }
}
