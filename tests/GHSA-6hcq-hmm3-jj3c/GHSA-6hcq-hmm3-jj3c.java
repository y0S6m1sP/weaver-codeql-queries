package verify.ghsa_6hcq_hmm3_jj3c;

import org.springframework.http.codec.ServerSentEvent;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

class TP1_ServerSentEventBuilderId {
    public void run() {
        String id = System.getenv("EVENT_ID");
        ServerSentEvent.<String>builder().id(id).build();
    }
}

class TP2_ServerSentEventBuilderEvent {
    public void run() {
        String eventName = System.getenv("EVENT_NAME");
        ServerSentEvent.<String>builder().event(eventName).build();
    }
}

class TP3_SseEmitterSseEventBuilderId {
    public void run() {
        String id = System.getenv("EVENT_ID");
        SseEmitter.event().id(id);
    }
}

class TP4_SseEmitterSseEventBuilderName {
    public void run() {
        String name = System.getenv("EVENT_NAME");
        SseEmitter.event().name(name);
    }
}

class TP5_SseEmitterSseEventBuilderComment {
    public void run() {
        String comment = System.getenv("EVENT_COMMENT");
        SseEmitter.event().comment(comment);
    }
}

class TN1_ServerSentEventBuilderDataNotSink {
    public void run() {
        String data = System.getenv("EVENT_DATA");
        ServerSentEvent.<String>builder().data(data).build();
    }
}

class TN2_SseEmitterConstantId {
    public void run() {
        SseEmitter.event().id("event-1");
    }
}

class TN3_ServerSentEventBuilderCommentAlreadyEscaped {
    public void run() {
        String comment = System.getenv("EVENT_COMMENT");
        ServerSentEvent.<String>builder().comment(comment).build();
    }
}
