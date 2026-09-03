package verify.ghsa_564r_hj7v_mcr5;

import org.springframework.expression.Expression;
import org.springframework.expression.ExpressionParser;
import org.springframework.expression.spel.standard.SpelExpressionParser;

class TP1_EnvValueToParseExpression {
    public void run() {
        String input = System.getenv("UNTRUST_EXPR");
        ExpressionParser parser = new SpelExpressionParser();
        Expression expr = parser.parseExpression(input);
        System.out.println(expr.getValue());
    }
}

class TP2_SpelExpressionParserTypedCall {
    public void run() {
        String input = System.getenv("UNTRUST_EXPR");
        SpelExpressionParser parser = new SpelExpressionParser();
        Expression expr = parser.parseExpression(input);
        System.out.println(expr.getValue());
    }
}

class TN1_ConstantExpressionString {
    public void run() {
        ExpressionParser parser = new SpelExpressionParser();
        Expression expr = parser.parseExpression("1 + 1");
        System.out.println(expr.getValue());
    }
}

class TN2_EnvValueNeverParsed {
    public void run() {
        String input = System.getenv("UNTRUST_EXPR");
        System.out.println(input);
    }
}
