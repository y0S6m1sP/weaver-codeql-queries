package verify.ghsa_h376_j262_vhq6;

import java.sql.Connection;
import java.sql.SQLException;
import org.h2.util.JdbcUtils;

class TP1_TaintedDriver {
    public void run() throws SQLException {
        String driver = System.getenv("UNTRUST_INPUT");
        Connection conn = JdbcUtils.getConnection(driver, "jdbc:h2:mem:test", "sa", "pw");
        conn.close();
    }
}

class TP2_TaintedUrl {
    public void run() throws SQLException {
        String url = System.getenv("UNTRUST_INPUT");
        Connection conn = JdbcUtils.getConnection("org.h2.Driver", url, "sa", "pw");
        conn.close();
    }
}

class TN1_OnlyTaintedUser {
    public void run() throws SQLException {
        String user = System.getenv("UNTRUST_INPUT");
        Connection conn = JdbcUtils.getConnection("org.h2.Driver", "jdbc:h2:mem:test", user, "pw");
        conn.close();
    }
}
