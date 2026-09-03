package verify.ghsa_wxr5_93ph_8wr9;

import org.apache.commons.beanutils.PropertyUtils;
import org.apache.commons.beanutils.PropertyUtilsBean;

class TP1_StaticPropertyUtilsGetProperty {
    public Object run(Object bean) throws Exception {
        String path = System.getenv("PROPERTY_PATH");
        return PropertyUtils.getProperty(bean, path);
    }
}

class TP2_InstancePropertyUtilsBeanGetProperty {
    public Object run(Object bean) throws Exception {
        String path = System.getenv("PROPERTY_PATH");
        PropertyUtilsBean utils = new PropertyUtilsBean();
        return utils.getProperty(bean, path);
    }
}

class TN1_ConstantPropertyPath {
    public Object run(Object bean) throws Exception {
        return PropertyUtils.getProperty(bean, "name");
    }
}
