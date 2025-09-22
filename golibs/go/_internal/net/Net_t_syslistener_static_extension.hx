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
@:keep @:allow(go._internal.net.Net.T_sysListener_asInterface) class T_sysListener_static_extension {
    @:keep
    @:tdfield
    static public function _listenUnixgram( _sl:go.Ref<go._internal.net.Net_t_syslistener.T_sysListener>, _ctx:go._internal.context.Context_context.Context, _laddr:go.Ref<go._internal.net.Net_unixaddr.UnixAddr>):{ var _0 : go.Ref<go._internal.net.Net_unixconn.UnixConn>; var _1 : go.Error; } {
        @:recv var _sl:go.Ref<go._internal.net.Net_t_syslistener.T_sysListener> = _sl;
        var _ctrlCtxFn:(go._internal.context.Context_context.Context, go.GoString, go.GoString, go._internal.syscall.Syscall_rawconn.RawConn) -> go.Error = null;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L235"
        if ((@:checkr _sl ?? throw "null pointer dereference").listenConfig.control != null) {
            _ctrlCtxFn = function(_cxt:go._internal.context.Context_context.Context, _network:go.GoString, _address:go.GoString, _c:go._internal.syscall.Syscall_rawconn.RawConn):go.Error {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L237"
                return (@:checkr _sl ?? throw "null pointer dereference").listenConfig.control(_network?.__copy__(), _address?.__copy__(), _c);
            };
        };
        var __tmp__ = go._internal.net.Net__unixsocket._unixSocket(_ctx, (@:checkr _sl ?? throw "null pointer dereference")._network?.__copy__(), go.Go.asInterface(_laddr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixaddrdotunixaddr.__type__godot_internaldotnetdotNet_unixaddrdotUnixAddr })), (null : go._internal.net.Net_t_sockaddr.T_sockaddr), ("listen" : go.GoString), _ctrlCtxFn), _fd:go.Ref<go._internal.net.Net_t_netfd.T_netFD> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L241"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L242"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L244"
        return { _0 : go._internal.net.Net__newunixconn._newUnixConn(_fd), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _listenUnix( _sl:go.Ref<go._internal.net.Net_t_syslistener.T_sysListener>, _ctx:go._internal.context.Context_context.Context, _laddr:go.Ref<go._internal.net.Net_unixaddr.UnixAddr>):{ var _0 : go.Ref<go._internal.net.Net_unixlistener.UnixListener>; var _1 : go.Error; } {
        @:recv var _sl:go.Ref<go._internal.net.Net_t_syslistener.T_sysListener> = _sl;
        var _ctrlCtxFn:(go._internal.context.Context_context.Context, go.GoString, go.GoString, go._internal.syscall.Syscall_rawconn.RawConn) -> go.Error = null;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L221"
        if ((@:checkr _sl ?? throw "null pointer dereference").listenConfig.control != null) {
            _ctrlCtxFn = function(_cxt:go._internal.context.Context_context.Context, _network:go.GoString, _address:go.GoString, _c:go._internal.syscall.Syscall_rawconn.RawConn):go.Error {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L223"
                return (@:checkr _sl ?? throw "null pointer dereference").listenConfig.control(_network?.__copy__(), _address?.__copy__(), _c);
            };
        };
        var __tmp__ = go._internal.net.Net__unixsocket._unixSocket(_ctx, (@:checkr _sl ?? throw "null pointer dereference")._network?.__copy__(), go.Go.asInterface(_laddr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixaddrdotunixaddr.__type__godot_internaldotnetdotNet_unixaddrdotUnixAddr })), (null : go._internal.net.Net_t_sockaddr.T_sockaddr), ("listen" : go.GoString), _ctrlCtxFn), _fd:go.Ref<go._internal.net.Net_t_netfd.T_netFD> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L227"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L228"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L230"
        return { _0 : (go.Go.setRef(({ _fd : _fd, _path : ((@:checkr _fd ?? throw "null pointer dereference")._laddr.string() : go.GoString)?.__copy__(), _unlink : true } : go._internal.net.Net_unixlistener.UnixListener), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixlistenerdotunixlistener.__type__godot_internaldotnetdotNet_unixlistenerdotUnixListener })) : go.Ref<go._internal.net.Net_unixlistener.UnixListener>), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _listenMulticastUDP( _sl:go.Ref<go._internal.net.Net_t_syslistener.T_sysListener>, _ctx:go._internal.context.Context_context.Context, _ifi:go.Ref<go._internal.net.Net_interface.Interface>, _gaddr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>):{ var _0 : go.Ref<go._internal.net.Net_udpconn.UDPConn>; var _1 : go.Error; } {
        @:recv var _sl:go.Ref<go._internal.net.Net_t_syslistener.T_sysListener> = _sl;
        var _ctrlCtxFn:(go._internal.context.Context_context.Context, go.GoString, go.GoString, go._internal.syscall.Syscall_rawconn.RawConn) -> go.Error = null;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L235"
        if ((@:checkr _sl ?? throw "null pointer dereference").listenConfig.control != null) {
            _ctrlCtxFn = function(_cxt:go._internal.context.Context_context.Context, _network:go.GoString, _address:go.GoString, _c:go._internal.syscall.Syscall_rawconn.RawConn):go.Error {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L237"
                return (@:checkr _sl ?? throw "null pointer dereference").listenConfig.control(_network?.__copy__(), _address?.__copy__(), _c);
            };
        };
        var __tmp__ = go._internal.net.Net__internetsocket._internetSocket(_ctx, (@:checkr _sl ?? throw "null pointer dereference")._network?.__copy__(), go.Go.asInterface(_gaddr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpaddrdotudpaddr.__type__godot_internaldotnetdotNet_udpaddrdotUDPAddr })), (null : go._internal.net.Net_t_sockaddr.T_sockaddr), (2 : go.GoInt), (0 : go.GoInt), ("listen" : go.GoString), _ctrlCtxFn), _fd:go.Ref<go._internal.net.Net_t_netfd.T_netFD> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L241"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L242"
            return { _0 : null, _1 : _err };
        };
        var _c = go._internal.net.Net__newudpconn._newUDPConn(_fd);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L245"
        {
            var _ip4 = ((@:checkr _gaddr ?? throw "null pointer dereference").iP.to4() : go._internal.net.Net_ip.IP);
            if (_ip4 != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L246"
                {
                    var _err = (go._internal.net.Net__listenipv4multicastudp._listenIPv4MulticastUDP(_c, _ifi, _ip4) : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L247"
                        _c.close();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L248"
                        return { _0 : null, _1 : _err };
                    };
                };
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L251"
                {
                    var _err = (go._internal.net.Net__listenipv6multicastudp._listenIPv6MulticastUDP(_c, _ifi, (@:checkr _gaddr ?? throw "null pointer dereference").iP) : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L252"
                        _c.close();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L253"
                        return { _0 : null, _1 : _err };
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L256"
        return { _0 : _c, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _listenUDP( _sl:go.Ref<go._internal.net.Net_t_syslistener.T_sysListener>, _ctx:go._internal.context.Context_context.Context, _laddr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>):{ var _0 : go.Ref<go._internal.net.Net_udpconn.UDPConn>; var _1 : go.Error; } {
        @:recv var _sl:go.Ref<go._internal.net.Net_t_syslistener.T_sysListener> = _sl;
        var _ctrlCtxFn:(go._internal.context.Context_context.Context, go.GoString, go.GoString, go._internal.syscall.Syscall_rawconn.RawConn) -> go.Error = null;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L221"
        if ((@:checkr _sl ?? throw "null pointer dereference").listenConfig.control != null) {
            _ctrlCtxFn = function(_cxt:go._internal.context.Context_context.Context, _network:go.GoString, _address:go.GoString, _c:go._internal.syscall.Syscall_rawconn.RawConn):go.Error {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L223"
                return (@:checkr _sl ?? throw "null pointer dereference").listenConfig.control(_network?.__copy__(), _address?.__copy__(), _c);
            };
        };
        var __tmp__ = go._internal.net.Net__internetsocket._internetSocket(_ctx, (@:checkr _sl ?? throw "null pointer dereference")._network?.__copy__(), go.Go.asInterface(_laddr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpaddrdotudpaddr.__type__godot_internaldotnetdotNet_udpaddrdotUDPAddr })), (null : go._internal.net.Net_t_sockaddr.T_sockaddr), (2 : go.GoInt), (0 : go.GoInt), ("listen" : go.GoString), _ctrlCtxFn), _fd:go.Ref<go._internal.net.Net_t_netfd.T_netFD> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L227"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L228"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L230"
        return { _0 : go._internal.net.Net__newudpconn._newUDPConn(_fd), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _listenTCPProto( _sl:go.Ref<go._internal.net.Net_t_syslistener.T_sysListener>, _ctx:go._internal.context.Context_context.Context, _laddr:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>, _proto:go.GoInt):{ var _0 : go.Ref<go._internal.net.Net_tcplistener.TCPListener>; var _1 : go.Error; } {
        @:recv var _sl:go.Ref<go._internal.net.Net_t_syslistener.T_sysListener> = _sl;
        var _ctrlCtxFn:(go._internal.context.Context_context.Context, go.GoString, go.GoString, go._internal.syscall.Syscall_rawconn.RawConn) -> go.Error = null;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L177"
        if ((@:checkr _sl ?? throw "null pointer dereference").listenConfig.control != null) {
            _ctrlCtxFn = function(_cxt:go._internal.context.Context_context.Context, _network:go.GoString, _address:go.GoString, _c:go._internal.syscall.Syscall_rawconn.RawConn):go.Error {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L179"
                return (@:checkr _sl ?? throw "null pointer dereference").listenConfig.control(_network?.__copy__(), _address?.__copy__(), _c);
            };
        };
        var __tmp__ = go._internal.net.Net__internetsocket._internetSocket(_ctx, (@:checkr _sl ?? throw "null pointer dereference")._network?.__copy__(), go.Go.asInterface(_laddr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpaddrdottcpaddr.__type__godot_internaldotnetdotNet_tcpaddrdotTCPAddr })), (null : go._internal.net.Net_t_sockaddr.T_sockaddr), (1 : go.GoInt), _proto, ("listen" : go.GoString), _ctrlCtxFn), _fd:go.Ref<go._internal.net.Net_t_netfd.T_netFD> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L183"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L184"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L186"
        return { _0 : (go.Go.setRef(({ _fd : _fd, _lc : (@:checkr _sl ?? throw "null pointer dereference").listenConfig?.__copy__() } : go._internal.net.Net_tcplistener.TCPListener), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcplistenerdottcplistener.__type__godot_internaldotnetdotNet_tcplistenerdotTCPListener })) : go.Ref<go._internal.net.Net_tcplistener.TCPListener>), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _listenTCP( _sl:go.Ref<go._internal.net.Net_t_syslistener.T_sysListener>, _ctx:go._internal.context.Context_context.Context, _laddr:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>):{ var _0 : go.Ref<go._internal.net.Net_tcplistener.TCPListener>; var _1 : go.Error; } {
        @:recv var _sl:go.Ref<go._internal.net.Net_t_syslistener.T_sysListener> = _sl;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L172"
        return _sl._listenTCPProto(_ctx, _laddr, (0 : go.GoInt));
    }
    @:keep
    @:tdfield
    static public function _listenMPTCP( _sl:go.Ref<go._internal.net.Net_t_syslistener.T_sysListener>, _ctx:go._internal.context.Context_context.Context, _laddr:go.Ref<go._internal.net.Net_tcpaddr.TCPAddr>):{ var _0 : go.Ref<go._internal.net.Net_tcplistener.TCPListener>; var _1 : go.Error; } {
        @:recv var _sl:go.Ref<go._internal.net.Net_t_syslistener.T_sysListener> = _sl;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/mptcpsock_stub.go#L18"
        return _sl._listenTCP(_ctx, _laddr);
    }
    @:keep
    @:tdfield
    static public function _listenIP( _sl:go.Ref<go._internal.net.Net_t_syslistener.T_sysListener>, _ctx:go._internal.context.Context_context.Context, _laddr:go.Ref<go._internal.net.Net_ipaddr.IPAddr>):{ var _0 : go.Ref<go._internal.net.Net_ipconn.IPConn>; var _1 : go.Error; } {
        @:recv var _sl:go.Ref<go._internal.net.Net_t_syslistener.T_sysListener> = _sl;
        var __tmp__ = go._internal.net.Net__parsenetwork._parseNetwork(_ctx, (@:checkr _sl ?? throw "null pointer dereference")._network?.__copy__(), true), _network:go.GoString = __tmp__._0, _proto:go.GoInt = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L140"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L141"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L143"
        {
            final __value__ = _network;
            if (__value__ == (("ip" : go.GoString)) || __value__ == (("ip4" : go.GoString)) || __value__ == (("ip6" : go.GoString))) {} else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L146"
                return { _0 : null, _1 : go.Go.asInterface(((@:checkr _sl ?? throw "null pointer dereference")._network : go._internal.net.Net_unknownnetworkerror.UnknownNetworkError), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unknownnetworkerrordotunknownnetworkerror.__type__godot_internaldotnetdotNet_unknownnetworkerrordotUnknownNetworkError) };
            };
        };
        var _ctrlCtxFn:(go._internal.context.Context_context.Context, go.GoString, go.GoString, go._internal.syscall.Syscall_rawconn.RawConn) -> go.Error = null;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L149"
        if ((@:checkr _sl ?? throw "null pointer dereference").listenConfig.control != null) {
            _ctrlCtxFn = function(_cxt:go._internal.context.Context_context.Context, _network:go.GoString, _address:go.GoString, _c:go._internal.syscall.Syscall_rawconn.RawConn):go.Error {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L151"
                return (@:checkr _sl ?? throw "null pointer dereference").listenConfig.control(_network?.__copy__(), _address?.__copy__(), _c);
            };
        };
        var __tmp__ = go._internal.net.Net__internetsocket._internetSocket(_ctx, _network?.__copy__(), go.Go.asInterface(_laddr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr })), (null : go._internal.net.Net_t_sockaddr.T_sockaddr), (3 : go.GoInt), _proto, ("listen" : go.GoString), _ctrlCtxFn), _fd:go.Ref<go._internal.net.Net_t_netfd.T_netFD> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L155"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L156"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L158"
        return { _0 : go._internal.net.Net__newipconn._newIPConn(_fd), _1 : (null : go.Error) };
    }
    @:embedded
    @:embeddededffieldsffun
    public static function setMultipathTCP( __self__:go._internal.net.Net_t_syslistener.T_sysListener, _0:Bool):Void return @:_5 __self__.setMultipathTCP(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function multipathTCP( __self__:go._internal.net.Net_t_syslistener.T_sysListener):Bool return @:_5 __self__.multipathTCP();
    @:embedded
    @:embeddededffieldsffun
    public static function listenPacket( __self__:go._internal.net.Net_t_syslistener.T_sysListener, _0:go._internal.context.Context_context.Context, _1:go.GoString, _2:go.GoString):{ var _0 : go._internal.net.Net_packetconn.PacketConn; var _1 : go.Error; } return @:_5 __self__.listenPacket(_0, _1, _2);
    @:embedded
    @:embeddededffieldsffun
    public static function listen( __self__:go._internal.net.Net_t_syslistener.T_sysListener, _0:go._internal.context.Context_context.Context, _1:go.GoString, _2:go.GoString):{ var _0 : go._internal.net.Net_listener.Listener; var _1 : go.Error; } return @:_5 __self__.listen(_0, _1, _2);
}
