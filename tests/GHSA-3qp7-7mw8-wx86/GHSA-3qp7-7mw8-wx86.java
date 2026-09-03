package verify.ghsa_3qp7_7mw8_wx86;

import io.netty.handler.ipfilter.IpFilterRuleType;
import io.netty.handler.ipfilter.IpSubnetFilter;
import io.netty.handler.ipfilter.IpSubnetFilterRule;
import io.netty.handler.ipfilter.RuleBasedIpFilter;

class TP1_IpSubnetFilter {
    public void run() {
        IpSubnetFilterRule rule = new IpSubnetFilterRule("::1", 64, IpFilterRuleType.ACCEPT);
        IpSubnetFilter filter = new IpSubnetFilter(rule);
        System.out.println(filter);
    }
}

class TP2_IpSubnetFilterAcceptIfNotFound {
    public void run() {
        IpSubnetFilterRule rule = new IpSubnetFilterRule("2001:db8::", 32, IpFilterRuleType.REJECT);
        IpSubnetFilter filter = new IpSubnetFilter(true, rule);
        System.out.println(filter);
    }
}

class TN1_IpSubnetFilterRuleDirect {
    public void run() {
        IpSubnetFilterRule rule = new IpSubnetFilterRule("::1", 64, IpFilterRuleType.ACCEPT);
        System.out.println(rule);
    }
}

class TN2_RuleBasedIpFilter {
    public void run() {
        IpSubnetFilterRule rule = new IpSubnetFilterRule("::1", 64, IpFilterRuleType.ACCEPT);
        RuleBasedIpFilter filter = new RuleBasedIpFilter(rule);
        System.out.println(filter);
    }
}
