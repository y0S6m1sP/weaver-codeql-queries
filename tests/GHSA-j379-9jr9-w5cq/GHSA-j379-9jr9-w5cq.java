package verify.ghsa_j379_9jr9_w5cq;

import javax.xml.bind.JAXBContext;
import javax.xml.bind.JAXBException;
import retrofit2.Retrofit;
import retrofit2.converter.gson.GsonConverterFactory;
import retrofit2.converter.jaxb.JaxbConverterFactory;

class TP1_JaxbConverterFactoryCreate {
    public Retrofit run() {
        return new Retrofit.Builder()
            .baseUrl("https://example.com")
            .addConverterFactory(JaxbConverterFactory.create())
            .build();
    }
}

class TP2_JaxbConverterFactoryCreateWithContext {
    public JaxbConverterFactory run() throws JAXBException {
        JAXBContext context = JAXBContext.newInstance(Object.class);
        return JaxbConverterFactory.create(context);
    }
}

class TN1_GsonConverterFactory {
    public Retrofit run() {
        return new Retrofit.Builder()
            .baseUrl("https://example.com")
            .addConverterFactory(GsonConverterFactory.create())
            .build();
    }
}
