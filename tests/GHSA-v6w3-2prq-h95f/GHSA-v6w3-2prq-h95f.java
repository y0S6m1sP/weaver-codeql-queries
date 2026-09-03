package verify.ghsa_v6w3_2prq_h95f;

import javax.el.ELContext;
import javax.el.ELProcessor;
import javax.el.ExpressionFactory;
import javax.el.MethodExpression;
import javax.el.ValueExpression;

class TP1_CreateValueExpressionThreeArg {
    public ValueExpression run(ELContext context) {
        String expr = System.getenv("EL_EXPRESSION");
        ExpressionFactory factory = ExpressionFactory.newInstance();
        return factory.createValueExpression(context, expr, String.class);
    }
}

class TP2_CreateMethodExpression {
    public MethodExpression run(ELContext context) {
        String expr = System.getenv("EL_METHOD_EXPRESSION");
        ExpressionFactory factory = ExpressionFactory.newInstance();
        return factory.createMethodExpression(context, expr, Object.class, new Class<?>[0]);
    }
}

class TP3_ElProcessorEval {
    public Object run() {
        String expr = System.getenv("EL_EXPRESSION");
        ELProcessor processor = new ELProcessor();
        return processor.eval(expr);
    }
}

class TN1_CreateValueExpressionTwoArg {
    public ValueExpression run() {
        String tainted = System.getenv("SOME_VALUE");
        ExpressionFactory factory = ExpressionFactory.newInstance();
        return factory.createValueExpression(tainted, String.class);
    }
}
