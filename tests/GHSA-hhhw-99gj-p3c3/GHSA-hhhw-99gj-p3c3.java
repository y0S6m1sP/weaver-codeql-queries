package verify.ghsa_hhhw_99gj_p3c3;

import org.yaml.snakeyaml.Yaml;

class TP1_YamlLoadUntrustedInput {
    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        Yaml yaml = new Yaml();
        yaml.load(input);
    }
}

class TP2_YamlLoadAsUntrustedInput {
    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        Yaml yaml = new Yaml();
        yaml.loadAs(input, Object.class);
    }
}

class TN1_YamlLoadConstantValue {
    public void run() {
        Yaml yaml = new Yaml();
        yaml.load("key: value");
    }
}

class TN2_UntrustedInputNotPassedToYaml {
    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        System.out.println("Got input: " + input);
        Yaml yaml = new Yaml();
        yaml.load("key: value");
    }
}
