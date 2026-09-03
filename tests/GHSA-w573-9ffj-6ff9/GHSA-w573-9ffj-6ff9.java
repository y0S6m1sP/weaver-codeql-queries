package verify.ghsa_w573_9ffj_6ff9;

import io.netty.channel.epoll.EpollDomainSocketChannel;
import io.netty.channel.epoll.EpollDomainSocketChannelConfig;
import io.netty.channel.kqueue.KQueueDomainSocketChannel;
import io.netty.channel.kqueue.KQueueDomainSocketChannelConfig;
import io.netty.channel.unix.DomainSocketReadMode;

class TP1_SetReadModeFileDescriptors {
    public void run() {
        EpollDomainSocketChannel channel = new EpollDomainSocketChannel();
        EpollDomainSocketChannelConfig config = channel.config();
        config.setReadMode(DomainSocketReadMode.FILE_DESCRIPTORS);
    }
}

class TP2_KQueueSetReadModeFileDescriptors {
    public void run() {
        KQueueDomainSocketChannel channel = new KQueueDomainSocketChannel();
        KQueueDomainSocketChannelConfig config = channel.config();
        config.setReadMode(DomainSocketReadMode.FILE_DESCRIPTORS);
    }
}

class TN1_SetReadModeBytes {
    public void run() {
        EpollDomainSocketChannel channel = new EpollDomainSocketChannel();
        EpollDomainSocketChannelConfig config = channel.config();
        config.setReadMode(DomainSocketReadMode.BYTES);
    }
}

class TN2_FileDescriptorsMentionedButSetReadModeNotCalled {
    public void run() {
        EpollDomainSocketChannel channel = new EpollDomainSocketChannel();
        EpollDomainSocketChannelConfig config = channel.config();
        System.out.println("Available mode: " + DomainSocketReadMode.FILE_DESCRIPTORS);
        config.setAllowHalfClosure(true);
    }
}
