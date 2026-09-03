package verify.ghsa_3pxv_7cmr_fjr4;

import java.nio.charset.StandardCharsets;
import org.apache.logging.log4j.core.layout.JsonLayout;
import org.apache.logging.log4j.core.layout.PatternLayout;
import org.apache.logging.log4j.core.layout.XmlLayout;

class TP1_XmlLayoutNewBuilder {
    public void run() {
        XmlLayout.Builder<?> builder = XmlLayout.newBuilder();
    }
}

class TP2_XmlLayoutCreateDefaultLayout {
    public void run() {
        XmlLayout layout = XmlLayout.createDefaultLayout();
    }
}

class TP3_XmlLayoutCreateLayout {
    public void run() {
        XmlLayout layout = XmlLayout.createLayout(
            true, false, false, false, StandardCharsets.UTF_8, false);
    }
}

class TN1_JsonLayoutNewBuilder {
    public void run() {
        JsonLayout.Builder<?> builder = JsonLayout.newBuilder();
    }
}

class TN2_PatternLayoutCreateDefaultLayout {
    public void run() {
        PatternLayout layout = PatternLayout.createDefaultLayout();
    }
}

class TN3_XmlLayoutOtherMethodCall {
    public void run(XmlLayout layout) {
        String contentType = layout.getContentType();
    }
}
