package verify.ghsa_562r_vg33_8x8h;

import java.io.InputStream;
import java.io.Reader;
import java.sql.PreparedStatement;
import java.sql.SQLException;

class TP1_SetBinaryStreamNoLength {
    public void run(PreparedStatement ps, InputStream in) throws SQLException {
        ps.setBinaryStream(1, in);
    }
}

class TP2_SetCharacterStreamNoLength {
    public void run(PreparedStatement ps, Reader reader) throws SQLException {
        ps.setCharacterStream(1, reader);
    }
}

class TN1_SetBinaryStreamWithLongLength {
    public void run(PreparedStatement ps, InputStream in) throws SQLException {
        ps.setBinaryStream(1, in, 1024L);
    }
}

class TN2_SetCharacterStreamWithIntLength {
    public void run(PreparedStatement ps, Reader reader) throws SQLException {
        ps.setCharacterStream(1, reader, 256);
    }
}

class TN3_SetAsciiStreamNotASink {
    public void run(PreparedStatement ps, InputStream in) throws SQLException {
        ps.setAsciiStream(1, in);
    }
}
