package verify.ghsa_v7wg_cpwc_24m4;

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

class TP2_TaintedSocketFactory {
    public void run() {
        String tainted = System.getenv("SOCKET_FACTORY_CLASS");
        PGSimpleDataSource ds = new PGSimpleDataSource();
        ds.setSocketFactory(tainted);
    }
}

class TP3_TaintedSslfactory {
    public void run() {
        String tainted = System.getenv("SSL_FACTORY_CLASS");
        PGSimpleDataSource ds = new PGSimpleDataSource();
        ds.setSslfactory(tainted);
    }
}

class TP4_TaintedSslhostnameverifier {
    public void run() {
        String tainted = System.getenv("SSL_HOSTNAME_VERIFIER_CLASS");
        PGSimpleDataSource ds = new PGSimpleDataSource();
        ds.setSslhostnameverifier(tainted);
    }
}

class TP5_TaintedSslpasswordcallback {
    public void run() {
        String tainted = System.getenv("SSL_PASSWORD_CALLBACK_CLASS");
        PGSimpleDataSource ds = new PGSimpleDataSource();
        ds.setSslpasswordcallback(tainted);
    }
}

class TN1_TaintedPropertiesNotUrl {
    public Connection run() throws SQLException {
        String tainted = System.getenv("SOCKET_FACTORY_CLASS");
        Properties props = new Properties();
        props.setProperty("socketFactory", tainted);
        return DriverManager.getConnection("jdbc:postgresql://localhost/db", props);
    }
}

class TN2_TaintedDatabaseNameNotClassNameSetter {
    public void run() {
        String tainted = System.getenv("DB_NAME");
        PGSimpleDataSource ds = new PGSimpleDataSource();
        ds.setDatabaseName(tainted);
    }
}
