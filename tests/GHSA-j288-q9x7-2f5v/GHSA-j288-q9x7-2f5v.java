package verify.ghsa_j288_q9x7_2f5v;

import org.apache.commons.lang3.ClassUtils;

class TP1_TaintedClassNameStringOverload {
    public void run() throws ClassNotFoundException {
        String className = System.getenv("UNTRUST_INPUT");
        Class<?> clazz = ClassUtils.getClass(className);
        System.out.println(clazz);
    }
}

class TP2_TaintedClassNameClassLoaderOverload {
    public void run() throws ClassNotFoundException {
        String className = System.getenv("UNTRUST_INPUT");
        ClassLoader loader = this.getClass().getClassLoader();
        Class<?> clazz = ClassUtils.getClass(loader, className);
        System.out.println(clazz);
    }
}

class TN1_ConstantClassName {
    public void run() throws ClassNotFoundException {
        Class<?> clazz = ClassUtils.getClass("java.lang.String");
        System.out.println(clazz);
    }
}
