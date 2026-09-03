package verify.ghsa_mjmj_j48q_9wg2;

import org.yaml.snakeyaml.Yaml;
import org.yaml.snakeyaml.constructor.SafeConstructor;

class TP1_ChainedUnsafeYamlLoad {
    public void run(String input) {
        new Yaml().load(input);
    }
}

class TP2_UnsafeYamlAssignedThenLoaded {
    public void run(String input) {
        Yaml yaml = new Yaml();
        System.out.println("about to parse");
        yaml.load(input);
    }
}

class TN1_SafeConstructorArgument {
    public void run(String input) {
        new Yaml(new SafeConstructor()).load(input);
    }
}

class TN2_UnusedUnsafeYamlWithSeparateSafeYaml {
    public void run(String input) {
        Yaml unusedUnsafeYaml = new Yaml();
        Yaml safeYaml = new Yaml(new SafeConstructor());
        safeYaml.load(input);
    }
}

class TN3_UnsafeYamlNoLoadCall {
    public void run() {
        Yaml yaml = new Yaml();
        System.out.println(yaml);
    }
}
