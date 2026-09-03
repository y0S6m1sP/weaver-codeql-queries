package verify.ghsa_g6hg_4v3c_6jq7;

import org.apache.iotdb.tsfile.read.filter.ValueFilter;
import org.apache.iotdb.tsfile.read.filter.basic.Filter;
import org.apache.iotdb.tsfile.read.filter.factory.FilterType;
import org.apache.iotdb.tsfile.read.filter.operator.Regexp;

class TP1_RegexpConstructor {
    public Regexp<String> run() {
        String pattern = System.getenv("REGEX_PATTERN");
        return new Regexp<>(pattern, FilterType.VALUE_FILTER);
    }
}

class TP2_ValueFilterRegexp {
    public Filter run() {
        String pattern = System.getenv("REGEX_PATTERN");
        return ValueFilter.regexp(pattern);
    }
}

class TN1_ConstantRegexp {
    public Regexp<String> run() {
        return new Regexp<>("^abc.*$", FilterType.VALUE_FILTER);
    }
}
