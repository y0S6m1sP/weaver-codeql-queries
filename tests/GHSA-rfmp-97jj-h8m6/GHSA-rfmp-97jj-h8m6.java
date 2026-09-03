package verify.ghsa_rfmp_97jj_h8m6;

import org.springframework.core.log.LogFormatUtils;

class TP1_EnvValueToFormatValue {
    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        String formatted = LogFormatUtils.formatValue(input, false);
        System.out.println(formatted);
    }
}

class TN1_ConstantValueToFormatValue {
    public void run() {
        String formatted = LogFormatUtils.formatValue("startup complete", false);
        System.out.println(formatted);
    }
}

class TN2_EnvValueNeverReachesFormatValue {
    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        System.out.println(input);
    }
}
