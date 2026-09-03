package verify.ghsa_24rp_q3w6_vc56;

import java.sql.PreparedStatement;
import java.sql.SQLException;

class TP1_TaintedSetStringValue {
    void run(PreparedStatement ps) throws SQLException {
        String tainted = System.getenv("UNTRUST_INPUT");
        ps.setString(1, tainted);
    }
}

class TN1_TaintedIndexNotValue {
    void run(PreparedStatement ps) throws SQLException {
        String taintedIndex = System.getenv("PARAM_INDEX");
        int idx = Integer.parseInt(taintedIndex);
        ps.setString(idx, "safe-constant-value");
    }
}

class TN2_TaintedValueNotSetString {
    void run(PreparedStatement ps) throws SQLException {
        String tainted = System.getenv("UNTRUST_INPUT");
        ps.setLong(1, Long.parseLong(tainted));
    }
}
