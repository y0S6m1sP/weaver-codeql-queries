package verify.ghsa_7v6m_28jr_rg84;

class TP1_JavaxConstraintTemplate {
    public boolean isValid(String value, javax.validation.ConstraintValidatorContext context) {
        String message = System.getenv("MESSAGE_TEMPLATE");
        context.buildConstraintViolationWithTemplate(message);
        return false;
    }
}

class TP2_JakartaConstraintTemplate {
    public boolean isValid(String value, jakarta.validation.ConstraintValidatorContext context) {
        String message = System.getenv("MESSAGE_TEMPLATE");
        context.buildConstraintViolationWithTemplate(message);
        return false;
    }
}

class TN1_ConstantTemplate {
    public boolean isValid(String value, javax.validation.ConstraintValidatorContext context) {
        context.buildConstraintViolationWithTemplate("value is not valid");
        return false;
    }
}

class TN2_TaintedButNotUsedAsTemplate {
    public boolean isValid(String value, javax.validation.ConstraintValidatorContext context) {
        String debugInfo = System.getenv("DEBUG_INFO");
        System.out.println(debugInfo);
        context.buildConstraintViolationWithTemplate("value is not valid");
        return false;
    }
}
