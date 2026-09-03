package verify.ghsa_xmv7_r254_6q78;

import io.netty.resolver.dns.DnsNameResolver;
import io.netty.resolver.dns.DnsNameResolverBuilder;

class TP1_BuildResolver {
    public void run() {
        DnsNameResolver resolver = new DnsNameResolverBuilder().build();
        System.out.println(resolver);
    }
}

class TN1_BuilderWithoutBuild {
    public void run() {
        DnsNameResolverBuilder builder = new DnsNameResolverBuilder().ndots(1);
        System.out.println(builder);
    }
}

class TN2_UnrelatedBuild {
    static class Widget {
        Widget build() {
            return this;
        }
    }

    public void run() {
        Widget widget = new Widget().build();
        System.out.println(widget);
    }
}
