package verify.ghsa_r38f_c4h4_hqq2;

import java.sql.ResultSet;
import java.sql.SQLException;

class TP1_RefreshRowCall {
    public void run(ResultSet rs) throws SQLException {
        rs.refreshRow();
    }
}

class TN1_DeleteRowNotRefreshRow {
    public void run(ResultSet rs) throws SQLException {
        rs.deleteRow();
    }
}

class TN2_UnrelatedRefreshRowMethod {
    static class Cache {
        void refreshRow() {
            System.out.println("refreshing an unrelated cache row");
        }
    }

    public void run() {
        new Cache().refreshRow();
    }
}
