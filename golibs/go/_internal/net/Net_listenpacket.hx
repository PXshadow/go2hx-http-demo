package go._internal.net;
import go._internal.net.netip.Netip;
import go._internal.internal.godebug.Godebug;
import go._internal.os.Os;
import go._internal.syscall.Syscall;
import go._internal.errors.Errors;
import go._internal.time.Time;
import go._internal.internal.poll.Poll;
import go._internal.sort.Sort;
import go._internal.context.Context;
import go._internal.internal.itoa.Itoa;
import go._internal.internal.bytealg.Bytealg;
import go._internal.io.fs.Fs;
import go._internal.io.Io;
import go._internal.sync.atomic_.Atomic_;
import _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage;
import go._internal.runtime.Runtime;
function listenPacket(_network:go.GoString, _address:go.GoString):{ var _0 : go._internal.net.Net_packetconn.PacketConn; var _1 : go.Error; } {
        var _lc:go._internal.net.Net_listenconfig.ListenConfig = ({} : go._internal.net.Net_listenconfig.ListenConfig);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/dial.go#L836"
        return _lc.listenPacket(go._internal.context.Context_background.background(), _network?.__copy__(), _address?.__copy__());
    }
