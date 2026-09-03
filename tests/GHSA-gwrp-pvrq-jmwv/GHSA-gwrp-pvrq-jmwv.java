package verify.ghsa_gwrp_pvrq_jmwv;

import org.apache.commons.io.FilenameUtils;

class TP1_TaintedFilenameNormalize {
    public String run() {
        String filename = System.getenv("UNTRUST_FILENAME");
        return FilenameUtils.normalize(filename);
    }
}

class TN1_ConstantFilename {
    public String run() {
        return FilenameUtils.normalize("reports/summary.txt");
    }
}

class TN2_TaintedNormalizeNoEndSeparator {
    public String run() {
        String filename = System.getenv("UNTRUST_FILENAME");
        return FilenameUtils.normalizeNoEndSeparator(filename);
    }
}
