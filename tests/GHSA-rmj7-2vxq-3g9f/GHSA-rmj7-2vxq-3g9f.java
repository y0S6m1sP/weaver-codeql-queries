package verify.ghsa_rmj7_2vxq_3g9f;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.jsontype.BasicPolymorphicTypeValidator;

class TP1_AllowIfSubTypeIsArray {
    public BasicPolymorphicTypeValidator build() {
        return BasicPolymorphicTypeValidator.builder()
            .allowIfBaseType(Object.class)
            .allowIfSubTypeIsArray()
            .build();
    }
}

class TN1_AllowIfSubTypeOnly {
    public BasicPolymorphicTypeValidator build() {
        return BasicPolymorphicTypeValidator.builder()
            .allowIfBaseType(Object.class)
            .allowIfSubType("com.example.SafeType")
            .build();
    }
}

class TN2_NoPolymorphicTypeValidator {
    public void run() {
        ObjectMapper mapper = new ObjectMapper();
        System.out.println(mapper);
    }
}
