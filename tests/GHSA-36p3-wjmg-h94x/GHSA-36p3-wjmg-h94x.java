package verify.ghsa_36p3_wjmg_h94x;

import java.time.LocalDate;
import java.util.Calendar;
import javax.servlet.http.HttpServletRequest;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.WebDataBinder;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.InitBinder;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;

class UserForm {
    private String name;
    private String email;

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
}

@Controller
class TP1_ImplicitPojoNoProtection {

    @PostMapping("/submit")
    public String handle(UserForm form) {
        return "result";
    }
}

@Controller
class TP2_ExplicitModelAttributeNoProtection {

    @PostMapping("/register")
    public String handle(@ModelAttribute UserForm form) {
        return "result";
    }
}

@Controller
class TP3_CalendarParamNoProtection {

    @PostMapping("/submit-calendar")
    public String handle(Calendar cal) {
        return "result";
    }
}

@Controller
class TN1_RequestParamOnly {

    @GetMapping("/search")
    public String handle(@RequestParam String q) {
        return "result";
    }
}

@Controller
class TN2_PerControllerInitBinder {

    @InitBinder
    public void initBinder(WebDataBinder binder) {
        binder.setDisallowedFields("class.*", "Class.*", "*.class.*", "*.Class.*");
    }

    @PostMapping("/submit")
    public String handle(UserForm form) {
        return "result";
    }
}

@Controller
class TN5_HttpServletRequestParam {

    @GetMapping("/raw")
    public String handle(HttpServletRequest request) {
        return "result";
    }
}

@Controller
class TN6_SimpleTypesOnly {

    @GetMapping("/items/{id}")
    public String handle(@PathVariable Long id, @RequestParam String name) {
        return "result";
    }
}

@Controller
class TN7_RequestBodyNotBinding {

    @PostMapping("/api/users")
    public String handle(@RequestBody UserForm form) {
        return "result";
    }
}

@Controller
class TN8_JavaTimeParamIsSimpleType {

    @PostMapping("/submit-date")
    public String handle(LocalDate date) {
        return "result";
    }
}
