package verify.ghsa_pr98_23f8_jwxv;

import ch.qos.logback.classic.boolex.JaninoEventEvaluator;

class TP1_TaintedExpression {
    public void run() throws Exception {
        String input = System.getenv("UNTRUST_INPUT");
        JaninoEventEvaluator evaluator = new JaninoEventEvaluator();
        evaluator.setExpression(input);
        evaluator.start();
    }
}

class TN1_ConstantExpression {
    public void run() {
        JaninoEventEvaluator evaluator = new JaninoEventEvaluator();
        evaluator.setExpression("return event.getLevel().isGreaterOrEqual(ch.qos.logback.classic.Level.WARN);");
    }
}

class TN2_InputNotInExpression {
    public void run() {
        String input = System.getenv("UNTRUST_INPUT");
        System.out.println("Got input: " + input);

        JaninoEventEvaluator evaluator = new JaninoEventEvaluator();
        evaluator.setExpression("return true;");
    }
}
