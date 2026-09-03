package verify.ghsa_6p4f_wcwh_5vvm;

import org.springframework.core.io.ClassPathResource;
import org.springframework.core.io.Resource;
import org.springframework.web.reactive.function.server.RouterFunctions;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;

class TP1_AddResourceHandlerServlet {
    public void configure(ResourceHandlerRegistry registry) {
        registry.addResourceHandler("/static/**").addResourceLocations("file:/data/static/");
    }
}

class TP2_RouterFunctionsResourcesReactive {
    public void configure() {
        Resource location = new ClassPathResource("static");
        RouterFunctions.resources("/static/**", location);
    }
}

class TN1_SetOrderNotResourceConfig {
    public void configure(ResourceHandlerRegistry registry) {
        registry.setOrder(1);
    }
}

class TN2_CustomRegistryClass {
    static class ResourceHandlerRegistry {
        ResourceHandlerRegistry addResourceHandler(String pattern) {
            return this;
        }

        void addResourceLocations(String location) {
        }
    }

    public void configure(ResourceHandlerRegistry registry) {
        registry.addResourceHandler("/static/**").addResourceLocations("file:/data/static/");
    }
}
