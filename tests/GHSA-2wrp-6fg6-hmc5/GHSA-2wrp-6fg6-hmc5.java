package verify.ghsa_2wrp_6fg6_hmc5;

import java.util.Scanner;
import org.springframework.web.util.UriComponentsBuilder;

class TP1_FromUriStringUntrustedInput {
    public void run() {
        String url = System.getenv("TARGET_URL");
        UriComponentsBuilder.fromUriString(url);
    }
}

class TP2_FromHttpUrlUntrustedInput {
    public void run(Scanner scanner) {
        String url = scanner.nextLine();
        UriComponentsBuilder.fromHttpUrl(url);
    }
}

class TN1_FromUriStringConstant {
    public void run() {
        UriComponentsBuilder.fromUriString("https://example.com/api");
    }
}

class TN2_UntrustedInputNotPassed {
    public void run() {
        String url = System.getenv("TARGET_URL");
        System.out.println("Got url: " + url);
        UriComponentsBuilder.fromUriString("https://example.com/api");
    }
}
