package verify.ghsa_4wp7_92pw_q264;

import org.springframework.stereotype.Controller;
import org.springframework.validation.DataBinder;
import org.springframework.web.bind.WebDataBinder;
import org.springframework.web.bind.annotation.InitBinder;
import org.springframework.web.bind.annotation.PostMapping;

@Controller
class TP1_InitBinderCallsSetDisallowedFields {

    @InitBinder
    public void initBinder(WebDataBinder binder) {
        binder.setDisallowedFields("class.*", "Class.*");
    }
}

class TP2_CallsSetAllowedFields {

    public void configure(DataBinder binder) {
        binder.setAllowedFields("name", "email");
    }
}

@Controller
class TN1_NoInitBinderAtAll {

    @PostMapping("/submit")
    public String handle() {
        return "result";
    }
}

class TN2_UnrelatedClassSameMethodName {

    static class FakeBinder {
        public void setDisallowedFields(String... fields) {
        }
    }

    public void configure(FakeBinder binder) {
        binder.setDisallowedFields("class.*");
    }
}
