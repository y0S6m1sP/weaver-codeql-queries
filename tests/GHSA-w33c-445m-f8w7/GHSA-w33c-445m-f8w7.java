package verify.ghsa_w33c_445m_f8w7;

import java.io.ByteArrayInputStream;
import okio.BufferedSource;
import okio.GzipSource;
import okio.Okio;
import okio.Source;

class TP1_NewGzipSource {
    public GzipSource run() {
        Source source = Okio.source(new ByteArrayInputStream(new byte[0]));
        return new GzipSource(source);
    }
}

class TN1_PlainBufferedSource {
    public BufferedSource run() {
        Source source = Okio.source(new ByteArrayInputStream(new byte[0]));
        return Okio.buffer(source);
    }
}
