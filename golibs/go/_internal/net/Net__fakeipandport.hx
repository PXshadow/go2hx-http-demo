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
function _fakeIPAndPort(_ip:go._internal.net.Net_ip.IP, _port:go.GoInt):{ var _0 : go._internal.net.Net_ip.IP; var _1 : go.GoInt; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L59"
        if (_ip == null) {
            _ip = go._internal.net.Net_ipv4.iPv4((127 : go.GoUInt8), (0 : go.GoUInt8), (0 : go.GoUInt8), (1 : go.GoUInt8));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L62"
        if (_port == ((0 : go.GoInt))) {
            _port = go._internal.net.Net__nextport._nextPort();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L65"
        return { _0 : _ip, _1 : _port };
    }
