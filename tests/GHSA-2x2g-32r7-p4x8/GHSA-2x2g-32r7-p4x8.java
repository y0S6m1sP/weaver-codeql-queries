package verify.ghsa_2x2g_32r7_p4x8;

import java.util.HashMap;
import java.util.Map;
import java.util.Properties;
import org.apache.kafka.clients.admin.AdminClient;
import org.apache.kafka.clients.consumer.KafkaConsumer;
import org.apache.kafka.clients.producer.KafkaProducer;
import org.apache.kafka.clients.producer.ProducerRecord;

class TP1_KafkaProducerTaintedProperties {
    public void run() {
        String value = System.getenv("KAFKA_SETTING");
        Properties props = new Properties();
        props.setProperty("some.setting", value);
        KafkaProducer<String, String> producer = new KafkaProducer<>(props);
        System.out.println(producer);
    }
}

class TP2_KafkaConsumerTaintedMap {
    public void run() {
        String value = System.getenv("KAFKA_SETTING");
        Map<String, Object> config = new HashMap<>();
        config.put("some.setting", value);
        KafkaConsumer<String, String> consumer = new KafkaConsumer<>(config);
        System.out.println(consumer);
    }
}

class TP3_AdminClientCreateTaintedProperties {
    public void run() {
        String value = System.getenv("KAFKA_SETTING");
        Properties props = new Properties();
        props.setProperty("some.setting", value);
        AdminClient client = AdminClient.create(props);
        System.out.println(client);
    }
}

class TN1_KafkaProducerConstantProperties {
    public void run() {
        Properties props = new Properties();
        props.setProperty("bootstrap.servers", "localhost:9092");
        KafkaProducer<String, String> producer = new KafkaProducer<>(props);
        System.out.println(producer);
    }
}

class TN2_UntrustedInputNeverReachesConfig {
    public void run() {
        String value = System.getenv("KAFKA_SETTING");
        System.out.println("Got: " + value);
    }
}

class TN3_TaintedRecordValueNotConfig {
    public void run() {
        Properties props = new Properties();
        props.setProperty("bootstrap.servers", "localhost:9092");
        KafkaProducer<String, String> producer = new KafkaProducer<>(props);

        String value = System.getenv("MESSAGE_BODY");
        producer.send(new ProducerRecord<>("topic", value));
    }
}
