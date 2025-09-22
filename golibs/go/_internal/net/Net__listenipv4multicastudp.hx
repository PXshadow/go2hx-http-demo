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
function _listenIPv4MulticastUDP(_c:go.Ref<go._internal.net.Net_udpconn.UDPConn>, _ifi:go.Ref<go._internal.net.Net_interface.Interface>, _ip:go._internal.net.Net_ip.IP):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L260"
        if (({
            final value = _ifi;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L261"
            {
                var _err = (go._internal.net.Net__setipv4multicastinterface._setIPv4MulticastInterface((@:checkr _c ?? throw "null pointer dereference")._conn._fd, _ifi) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L262"
                    return _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L265"
        {
            var _err = (go._internal.net.Net__setipv4multicastloopback._setIPv4MulticastLoopback((@:checkr _c ?? throw "null pointer dereference")._conn._fd, false) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L266"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L268"
        {
            var _err = (go._internal.net.Net__joinipv4group._joinIPv4Group((@:checkr _c ?? throw "null pointer dereference")._conn._fd, _ifi, _ip) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L269"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L271"
        return (null : go.Error);
    }
