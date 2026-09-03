package verify.ghsa_98qh_xjc8_98pq;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;
import org.postgresql.ds.PGSimpleDataSource;

class TP1_TaintedConnectionUrl {
    public Connection run() throws SQLException {
        String tainted = System.getenv("DB_URL");
        return DriverManager.getConnection(tainted);
    }
}

class TP2_TaintedSetUrl {
    public void run() {
        String tainted = System.getenv("DB_URL");
        PGSimpleDataSource ds = new PGSimpleDataSource();
        ds.setUrl(tainted);
    }
}

class TN1_TaintedPropertiesNotUrl {
    public Connection run() throws SQLException {
        String tainted = System.getenv("DB_PASSWORD");
        Properties props = new Properties();
        props.setProperty("password", tainted);
        return DriverManager.getConnection("jdbc:postgresql://localhost/db", props);
    }
}

class TN2_TaintedServerNamesArrayNotUrl {
    public void run() {
        String tainted = System.getenv("DB_HOST");
        PGSimpleDataSource ds = new PGSimpleDataSource();
        ds.setServerNames(new String[] { tainted });
    }
}
