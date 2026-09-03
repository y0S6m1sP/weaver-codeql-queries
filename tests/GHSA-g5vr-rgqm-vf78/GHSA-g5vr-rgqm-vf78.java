package verify.ghsa_g5vr_rgqm_vf78;

import org.springframework.core.io.ClassPathResource;
import org.springframework.core.io.Resource;
import org.springframework.web.reactive.function.server.RouterFunctions;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;

class TP1_RouterFunctionsResourcesReactive {
    public void configure() {
        Resource location = new ClassPathResource("static");
        RouterFunctions.resources("/static/**", location);
    }
}

class TP2_RouterFunctionsResourcesServlet {
    public void configure() {
        Resource location = new ClassPathResource("static");
        org.springframework.web.servlet.function.RouterFunctions.resources("/static/**", location);
    }
}

class TN1_SetOrderNotResourceConfig {
    public void configure(ResourceHandlerRegistry registry) {
        registry.setOrder(1);
    }
}

class TN2_AddResourceHandlerServletOutOfScope {
    public void configure(ResourceHandlerRegistry registry) {
        registry.addResourceHandler("/static/**").addResourceLocations("file:/data/static/");
    }
}
