package verify.ghsa_4773_3jfm_qmx3;

import org.springframework.web.reactive.config.ViewResolverRegistry;
import org.springframework.web.reactive.result.view.script.ScriptTemplateConfigurer;

class TP1_ScriptTemplateCall {
    public void configure(ViewResolverRegistry registry) {
        registry.scriptTemplate();
    }
}

class TP2_NewScriptTemplateConfigurer {
    public ScriptTemplateConfigurer build() {
        return new ScriptTemplateConfigurer();
    }
}

class TP3_MvcScriptTemplateCall {
    public void configure(org.springframework.web.servlet.config.annotation.ViewResolverRegistry registry) {
        registry.scriptTemplate();
    }
}

class TP4_NewMvcScriptTemplateConfigurer {
    public org.springframework.web.servlet.view.script.ScriptTemplateConfigurer build() {
        return new org.springframework.web.servlet.view.script.ScriptTemplateConfigurer();
    }
}

class TN1_FreeMarkerCall {
    public void configure(ViewResolverRegistry registry) {
        registry.freeMarker();
    }
}

class TN2_CustomConfigurerClass {
    static class ScriptTemplateConfigurer {
        ScriptTemplateConfigurer() {
        }
    }

    public ScriptTemplateConfigurer build() {
        return new ScriptTemplateConfigurer();
    }
}
