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
function _listenIPv6MulticastUDP(_c:go.Ref<go._internal.net.Net_udpconn.UDPConn>, _ifi:go.Ref<go._internal.net.Net_interface.Interface>, _ip:go._internal.net.Net_ip.IP):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L275"
        if (({
            final value = _ifi;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L276"
            {
                var _err = (go._internal.net.Net__setipv6multicastinterface._setIPv6MulticastInterface((@:checkr _c ?? throw "null pointer dereference")._conn._fd, _ifi) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L277"
                    return _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L280"
        {
            var _err = (go._internal.net.Net__setipv6multicastloopback._setIPv6MulticastLoopback((@:checkr _c ?? throw "null pointer dereference")._conn._fd, false) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L281"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L283"
        {
            var _err = (go._internal.net.Net__joinipv6group._joinIPv6Group((@:checkr _c ?? throw "null pointer dereference")._conn._fd, _ifi, _ip) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L284"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L286"
        return (null : go.Error);
    }
