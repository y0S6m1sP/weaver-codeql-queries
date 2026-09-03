package verify.ghsa_673j_qm5f_xpv8;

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

class TP2_TaintedLoggerFile {
    public void run() {
        String tainted = System.getenv("LOGGER_FILE");
        PGSimpleDataSource ds = new PGSimpleDataSource();
        ds.setLoggerFile(tainted);
    }
}

class TP3_TaintedLoggerLevel {
    public void run() {
        String tainted = System.getenv("LOGGER_LEVEL");
        PGSimpleDataSource ds = new PGSimpleDataSource();
        ds.setLoggerLevel(tainted);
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

class TN2_TaintedDatabaseNameNotLoggerSetter {
    public void run() {
        String tainted = System.getenv("DB_NAME");
        PGSimpleDataSource ds = new PGSimpleDataSource();
        ds.setDatabaseName(tainted);
    }
}
