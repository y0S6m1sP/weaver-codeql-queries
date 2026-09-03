package verify.ghsa_wg35_8jpf_2xv3;

import org.springframework.web.servlet.resource.PathResourceResolver;

class TP1_NewEncodedResourceResolverServlet {
    public org.springframework.web.servlet.resource.EncodedResourceResolver build() {
        return new org.springframework.web.servlet.resource.EncodedResourceResolver();
    }
}

class TP2_NewEncodedResourceResolverReactive {
    public org.springframework.web.reactive.resource.EncodedResourceResolver build() {
        return new org.springframework.web.reactive.resource.EncodedResourceResolver();
    }
}

class TN1_NewPathResourceResolver {
    public PathResourceResolver build() {
        return new PathResourceResolver();
    }
}

class TN2_CustomResolverClass {
    static class EncodedResourceResolver {
        EncodedResourceResolver() {
        }
    }

    public EncodedResourceResolver build() {
        return new EncodedResourceResolver();
    }
}
