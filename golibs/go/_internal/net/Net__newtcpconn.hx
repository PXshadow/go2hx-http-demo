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
function _newTCPConn(_fd:go.Ref<go._internal.net.Net_t_netfd.T_netFD>, _keepAlive:go._internal.time.Time_duration.Duration, _keepAliveHook:go._internal.time.Time_duration.Duration -> Void):go.Ref<go._internal.net.Net_tcpconn.TCPConn> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L239"
        go._internal.net.Net__setnodelay._setNoDelay(_fd, true);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L240"
        if (_keepAlive == ((0i64 : go._internal.time.Time_duration.Duration))) {
            _keepAlive = (15000000000i64 : go._internal.time.Time_duration.Duration);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L243"
        if ((_keepAlive > (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L244"
            go._internal.net.Net__setkeepalive._setKeepAlive(_fd, true);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L245"
            go._internal.net.Net__setkeepaliveperiod._setKeepAlivePeriod(_fd, _keepAlive);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L246"
            if (_keepAliveHook != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L247"
                _keepAliveHook(_keepAlive);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L250"
        return (go.Go.setRef((new go._internal.net.Net_tcpconn.TCPConn((new go._internal.net.Net_t_conn.T_conn(_fd) : go._internal.net.Net_t_conn.T_conn)) : go._internal.net.Net_tcpconn.TCPConn), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpconndottcpconn.__type__godot_internaldotnetdotNet_tcpconndotTCPConn })) : go.Ref<go._internal.net.Net_tcpconn.TCPConn>);
    }
