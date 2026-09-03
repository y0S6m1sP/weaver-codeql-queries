package verify.ghsa_wvp2_9ppw_337j;

import com.linecorp.armeria.server.Server;
import com.linecorp.armeria.server.ServerBuilder;

class TP1_DecoratorUnder {
    public Server run() {
        ServerBuilder sb = Server.builder();
        sb.decoratorUnder("/admin", (delegate, ctx, req) -> delegate.serve(ctx, req));
        return sb.build();
    }
}

class TN1_PlainDecorator {
    public Server run() {
        ServerBuilder sb = Server.builder();
        sb.decorator("/admin", (delegate, ctx, req) -> delegate.serve(ctx, req));
        return sb.build();
    }
}
