package verify.ghsa_7pwc_h2j2_rjgj;

import org.apache.thrift.transport.TSSLTransportFactory;
import org.apache.thrift.transport.TSocket;
import org.apache.thrift.transport.TTransportException;

class TP1_GetClientSocketTwoArg {
    public TSocket run() throws TTransportException {
        return TSSLTransportFactory.getClientSocket("example.com", 9090);
    }
}

class TN1_PlainTSocket {
    public TSocket run() throws TTransportException {
        return new TSocket("example.com", 9090);
    }
}
