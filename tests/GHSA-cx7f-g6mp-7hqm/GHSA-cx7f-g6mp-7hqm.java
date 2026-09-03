package verify.ghsa_cx7f_g6mp_7hqm;

import org.springframework.core.io.ClassPathResource;
import org.springframework.core.io.FileSystemResource;
import org.springframework.core.io.Resource;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;

class TP1_RouterFunctionsResourcesFileSystemResource {
    public void configure() {
        FileSystemResource location = new FileSystemResource("/data/static/");
        org.springframework.web.reactive.function.server.RouterFunctions.resources("/static/**", location);
    }
}

class TP2_RouterFunctionsResourcesServletFileSystemResource {
    public void configure() {
        FileSystemResource location = new FileSystemResource("/data/static/");
        org.springframework.web.servlet.function.RouterFunctions.resources("/static/**", location);
    }
}

class TN1_RouterFunctionsResourcesClassPathResource {
    public void configure() {
        Resource location = new ClassPathResource("static");
        org.springframework.web.reactive.function.server.RouterFunctions.resources("/static/**", location);
    }
}

class TN2_AddResourceHandlerNotRouterFunctions {
    public void configure(ResourceHandlerRegistry registry) {
        registry.addResourceHandler("/static/**").addResourceLocations("file:/data/static/");
    }
}
