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
@:keep @:allow(go._internal.net.Net.UDPConn_asInterface) class UDPConn_static_extension {
    @:keep
    @:tdfield
    static public function _writeMsgAddrPort( _c:go.Ref<go._internal.net.Net_udpconn.UDPConn>, _b:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _addr:go._internal.net.netip.Netip_addrport.AddrPort):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_udpconn.UDPConn> = _c;
        var _n = (0 : go.GoInt), _oobn = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L180"
        if (((@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._isConnected && _addr.isValid() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L181"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : go._internal.net.Net_errwritetoconnected.errWriteToConnected };
                _n = __tmp__._0;
                _oobn = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L183"
        if ((!(@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._isConnected && !_addr.isValid() : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L184"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : go._internal.net.Net__errmissingaddress._errMissingAddress };
                _n = __tmp__._0;
                _oobn = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L187"
        {
            final __value__ = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._family;
            if (__value__ == ((2 : go.GoInt))) {
                var __tmp__ = go._internal.net.Net__addrporttosockaddrinet4._addrPortToSockaddrInet4(_addr?.__copy__()), _sa:go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4 = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L190"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L191"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : _err };
                        _n = __tmp__._0;
                        _oobn = __tmp__._1;
                        _err = __tmp__._2;
                        __tmp__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L193"
                return ({
                    @:explicitConversion final __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._conn._fd._writeMsgInet4(_b, _oob, (go.Go.setRef(_sa, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet4dotsockaddrinet4.__type__godot_internaldotsyscalldotSyscall_sockaddrinet4dotSockaddrInet4 })) : go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>));
                    { _0 : __tmp__._0, _1 : __tmp__._1, _2 : __tmp__._2 };
                });
            } else if (__value__ == ((3 : go.GoInt))) {
                var __tmp__ = go._internal.net.Net__addrporttosockaddrinet6._addrPortToSockaddrInet6(_addr?.__copy__()), _sa:go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6 = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L196"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L197"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : _err };
                        _n = __tmp__._0;
                        _oobn = __tmp__._1;
                        _err = __tmp__._2;
                        __tmp__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L199"
                return ({
                    @:explicitConversion final __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._conn._fd._writeMsgInet6(_b, _oob, (go.Go.setRef(_sa, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet6dotsockaddrinet6.__type__godot_internaldotsyscalldotSyscall_sockaddrinet6dotSockaddrInet6 })) : go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>));
                    { _0 : __tmp__._0, _1 : __tmp__._1, _2 : __tmp__._2 };
                });
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L201"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : go.Go.asInterface((go.Go.setRef(({ err : ("invalid address family" : go.GoString), addr : (_addr.addr().string() : go.GoString)?.__copy__() } : go._internal.net.Net_addrerror.AddrError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) : go.Ref<go._internal.net.Net_addrerror.AddrError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) };
                    _n = __tmp__._0;
                    _oobn = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _writeMsg( _c:go.Ref<go._internal.net.Net_udpconn.UDPConn>, _b:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _addr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_udpconn.UDPConn> = _c;
        var _n = (0 : go.GoInt), _oobn = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L166"
        if (((@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._isConnected && ({
            final value = _addr;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L167"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : go._internal.net.Net_errwritetoconnected.errWriteToConnected };
                _n = __tmp__._0;
                _oobn = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L169"
        if ((!(@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._isConnected && ({
            final value = _addr;
            (value == null || (value : Dynamic).__nil__);
        }) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L170"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : go._internal.net.Net__errmissingaddress._errMissingAddress };
                _n = __tmp__._0;
                _oobn = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        var __tmp__ = _addr._sockaddr((@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._family), _sa:go._internal.syscall.Syscall_sockaddr.Sockaddr = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L173"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L174"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : _err };
                _n = __tmp__._0;
                _oobn = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L176"
        return ({
            @:explicitConversion final __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._conn._fd._writeMsg(_b, _oob, _sa);
            { _0 : __tmp__._0, _1 : __tmp__._1, _2 : __tmp__._2 };
        });
    }
    @:keep
    @:tdfield
    static public function _writeToAddrPort( _c:go.Ref<go._internal.net.Net_udpconn.UDPConn>, _b:go.Slice<go.GoUInt8>, _addr:go._internal.net.netip.Netip_addrport.AddrPort):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_udpconn.UDPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L140"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._isConnected) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L141"
            return { _0 : (0 : go.GoInt), _1 : go._internal.net.Net_errwritetoconnected.errWriteToConnected };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L143"
        if (!_addr.isValid()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L144"
            return { _0 : (0 : go.GoInt), _1 : go._internal.net.Net__errmissingaddress._errMissingAddress };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L147"
        {
            final __value__ = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._family;
            if (__value__ == ((2 : go.GoInt))) {
                var __tmp__ = go._internal.net.Net__addrporttosockaddrinet4._addrPortToSockaddrInet4(_addr?.__copy__()), _sa:go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4 = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L150"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L151"
                    return { _0 : (0 : go.GoInt), _1 : _err };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L153"
                return (@:checkr _c ?? throw "null pointer dereference")._conn._fd._writeToInet4(_b, (go.Go.setRef(_sa, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet4dotsockaddrinet4.__type__godot_internaldotsyscalldotSyscall_sockaddrinet4dotSockaddrInet4 })) : go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>));
            } else if (__value__ == ((3 : go.GoInt))) {
                var __tmp__ = go._internal.net.Net__addrporttosockaddrinet6._addrPortToSockaddrInet6(_addr?.__copy__()), _sa:go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6 = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L156"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L157"
                    return { _0 : (0 : go.GoInt), _1 : _err };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L159"
                return (@:checkr _c ?? throw "null pointer dereference")._conn._fd._writeToInet6(_b, (go.Go.setRef(_sa, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet6dotsockaddrinet6.__type__godot_internaldotsyscalldotSyscall_sockaddrinet6dotSockaddrInet6 })) : go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>));
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L161"
                return { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((go.Go.setRef(({ err : ("invalid address family" : go.GoString), addr : (_addr.addr().string() : go.GoString)?.__copy__() } : go._internal.net.Net_addrerror.AddrError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) : go.Ref<go._internal.net.Net_addrerror.AddrError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _writeTo( _c:go.Ref<go._internal.net.Net_udpconn.UDPConn>, _b:go.Slice<go.GoUInt8>, _addr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_udpconn.UDPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L114"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._isConnected) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L115"
            return { _0 : (0 : go.GoInt), _1 : go._internal.net.Net_errwritetoconnected.errWriteToConnected };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L117"
        if (({
            final value = _addr;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L118"
            return { _0 : (0 : go.GoInt), _1 : go._internal.net.Net__errmissingaddress._errMissingAddress };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L121"
        {
            final __value__ = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._family;
            if (__value__ == ((2 : go.GoInt))) {
                var __tmp__ = go._internal.net.Net__iptosockaddrinet4._ipToSockaddrInet4((@:checkr _addr ?? throw "null pointer dereference").iP, (@:checkr _addr ?? throw "null pointer dereference").port), _sa:go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4 = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L124"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L125"
                    return { _0 : (0 : go.GoInt), _1 : _err };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L127"
                return (@:checkr _c ?? throw "null pointer dereference")._conn._fd._writeToInet4(_b, (go.Go.setRef(_sa, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet4dotsockaddrinet4.__type__godot_internaldotsyscalldotSyscall_sockaddrinet4dotSockaddrInet4 })) : go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>));
            } else if (__value__ == ((3 : go.GoInt))) {
                var __tmp__ = go._internal.net.Net__iptosockaddrinet6._ipToSockaddrInet6((@:checkr _addr ?? throw "null pointer dereference").iP, (@:checkr _addr ?? throw "null pointer dereference").port, (@:checkr _addr ?? throw "null pointer dereference").zone?.__copy__()), _sa:go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6 = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L130"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L131"
                    return { _0 : (0 : go.GoInt), _1 : _err };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L133"
                return (@:checkr _c ?? throw "null pointer dereference")._conn._fd._writeToInet6(_b, (go.Go.setRef(_sa, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet6dotsockaddrinet6.__type__godot_internaldotsyscalldotSyscall_sockaddrinet6dotSockaddrInet6 })) : go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>));
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L135"
                return { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((go.Go.setRef(({ err : ("invalid address family" : go.GoString), addr : ((@:checkr _addr ?? throw "null pointer dereference").iP.string() : go.GoString)?.__copy__() } : go._internal.net.Net_addrerror.AddrError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) : go.Ref<go._internal.net.Net_addrerror.AddrError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrerrordotaddrerror.__type__godot_internaldotnetdotNet_addrerrordotAddrError })) };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _readMsg( _c:go.Ref<go._internal.net.Net_udpconn.UDPConn>, _b:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go._internal.net.netip.Netip_addrport.AddrPort; var _4 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_udpconn.UDPConn> = _c;
        var _n = (0 : go.GoInt), _oobn = (0 : go.GoInt), _flags = (0 : go.GoInt), _addr = ({} : go._internal.net.netip.Netip_addrport.AddrPort), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L98"
        {
            final __value__ = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._family;
            if (__value__ == ((2 : go.GoInt))) {
                var _sa:go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4 = ({} : go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4);
                {
                    var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._conn._fd._readMsgInet4(_b, _oob, (0 : go.GoInt), (go.Go.setRef(_sa, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet4dotsockaddrinet4.__type__godot_internaldotsyscalldotSyscall_sockaddrinet4dotSockaddrInet4 })) : go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>));
                    _n = @:tmpset0 __tmp__._0;
                    _oobn = @:tmpset0 __tmp__._1;
                    _flags = @:tmpset0 __tmp__._2;
                    _err = @:tmpset0 __tmp__._3;
                };
                var _ip = (go._internal.net.netip.Netip_addrfrom4.addrFrom4(_sa.addr?.__copy__())?.__copy__() : go._internal.net.netip.Netip_addr.Addr);
                _addr = go._internal.net.netip.Netip_addrportfrom.addrPortFrom(_ip?.__copy__(), (_sa.port : go.GoUInt16))?.__copy__();
            } else if (__value__ == ((3 : go.GoInt))) {
                var _sa:go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6 = ({} : go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6);
                {
                    var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._conn._fd._readMsgInet6(_b, _oob, (0 : go.GoInt), (go.Go.setRef(_sa, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet6dotsockaddrinet6.__type__godot_internaldotsyscalldotSyscall_sockaddrinet6dotSockaddrInet6 })) : go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>));
                    _n = @:tmpset0 __tmp__._0;
                    _oobn = @:tmpset0 __tmp__._1;
                    _flags = @:tmpset0 __tmp__._2;
                    _err = @:tmpset0 __tmp__._3;
                };
                var _ip = (go._internal.net.netip.Netip_addrfrom16.addrFrom16(_sa.addr?.__copy__()).withZone(go._internal.net.Net__zonecache._zoneCache._name((_sa.zoneId : go.GoInt))?.__copy__())?.__copy__() : go._internal.net.netip.Netip_addr.Addr);
                _addr = go._internal.net.netip.Netip_addrportfrom.addrPortFrom(_ip?.__copy__(), (_sa.port : go.GoUInt16))?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L110"
        return { _0 : _n, _1 : _oobn, _2 : _flags, _3 : _addr, _4 : _err };
    }
    @:keep
    @:tdfield
    static public function _readFromAddrPort( _c:go.Ref<go._internal.net.Net_udpconn.UDPConn>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go._internal.net.netip.Netip_addrport.AddrPort; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_udpconn.UDPConn> = _c;
        var _n = (0 : go.GoInt), _addr = ({} : go._internal.net.netip.Netip_addrport.AddrPort), _err = (null : go.Error);
        var _ip:go._internal.net.netip.Netip_addr.Addr = ({} : go._internal.net.netip.Netip_addr.Addr);
        var _port:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L75"
        {
            final __value__ = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._family;
            if (__value__ == ((2 : go.GoInt))) {
                var _from:go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4 = ({} : go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4);
                {
                    var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._conn._fd._readFromInet4(_b, (go.Go.setRef(_from, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet4dotsockaddrinet4.__type__godot_internaldotsyscalldotSyscall_sockaddrinet4dotSockaddrInet4 })) : go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>));
                    _n = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L79"
                if (_err == null) {
                    _ip = go._internal.net.netip.Netip_addrfrom4.addrFrom4(_from.addr?.__copy__())?.__copy__();
                    _port = _from.port;
                };
            } else if (__value__ == ((3 : go.GoInt))) {
                var _from:go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6 = ({} : go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6);
                {
                    var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._conn._fd._readFromInet6(_b, (go.Go.setRef(_from, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet6dotsockaddrinet6.__type__godot_internaldotsyscalldotSyscall_sockaddrinet6dotSockaddrInet6 })) : go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>));
                    _n = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L86"
                if (_err == null) {
                    _ip = go._internal.net.netip.Netip_addrfrom16.addrFrom16(_from.addr?.__copy__()).withZone(go._internal.net.Net__zonecache._zoneCache._name((_from.zoneId : go.GoInt))?.__copy__())?.__copy__();
                    _port = _from.port;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L91"
        if (_err == null) {
            _addr = go._internal.net.netip.Netip_addrportfrom.addrPortFrom(_ip?.__copy__(), (_port : go.GoUInt16))?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L94"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go._internal.net.netip.Netip_addrport.AddrPort; var _2 : go.Error; } = { _0 : _n, _1 : _addr?.__copy__(), _2 : _err };
            _n = __tmp__._0;
            _addr = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _readFrom( _c:go.Ref<go._internal.net.Net_udpconn.UDPConn>, _b:go.Slice<go.GoUInt8>, _addr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>):{ var _0 : go.GoInt; var _1 : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_udpconn.UDPConn> = _c;
        var _n:go.GoInt = (0 : go.GoInt);
        var _err:go.Error = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L49"
        {
            final __value__ = (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._family;
            if (__value__ == ((2 : go.GoInt))) {
                var _from:go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4 = ({} : go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4);
                {
                    var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._conn._fd._readFromInet4(_b, (go.Go.setRef(_from, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet4dotsockaddrinet4.__type__godot_internaldotsyscalldotSyscall_sockaddrinet4dotSockaddrInet4 })) : go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>));
                    _n = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L53"
                if (_err == null) {
                    var _ip = _from.addr?.__copy__();
                    {
                        var __tmp__ = ({ iP : (_ip.__slice__(0) : go.Slice<go.GoUInt8>), port : _from.port } : go._internal.net.Net_udpaddr.UDPAddr);
                        var x = (_addr : go._internal.net.Net_udpaddr.UDPAddr);
                        x.iP = __tmp__?.iP;
                        x.port = __tmp__?.port;
                        x.zone = __tmp__?.zone;
                    };
                };
            } else if (__value__ == ((3 : go.GoInt))) {
                var _from:go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6 = ({} : go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6);
                {
                    var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._conn._fd._readFromInet6(_b, (go.Go.setRef(_from, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet6dotsockaddrinet6.__type__godot_internaldotsyscalldotSyscall_sockaddrinet6dotSockaddrInet6 })) : go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>));
                    _n = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L60"
                if (_err == null) {
                    var _ip = _from.addr?.__copy__();
                    {
                        var __tmp__ = ({ iP : (_ip.__slice__(0) : go.Slice<go.GoUInt8>), port : _from.port, zone : go._internal.net.Net__zonecache._zoneCache._name((_from.zoneId : go.GoInt))?.__copy__() } : go._internal.net.Net_udpaddr.UDPAddr);
                        var x = (_addr : go._internal.net.Net_udpaddr.UDPAddr);
                        x.iP = __tmp__?.iP;
                        x.port = __tmp__?.port;
                        x.zone = __tmp__?.zone;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L65"
        if (_err != null) {
            _addr = null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock_posix.go#L69"
        return { _0 : _n, _1 : _addr, _2 : _err };
    }
    @:keep
    @:tdfield
    static public function writeMsgUDPAddrPort( _c:go.Ref<go._internal.net.Net_udpconn.UDPConn>, _b:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _addr:go._internal.net.netip.Netip_addrport.AddrPort):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_udpconn.UDPConn> = _c;
        var _n = (0 : go.GoInt), _oobn = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L271"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L272"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
                _n = __tmp__._0;
                _oobn = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        {
            var __tmp__ = _c._writeMsgAddrPort(_b, _oob, _addr?.__copy__());
            _n = @:tmpset0 __tmp__._0;
            _oobn = @:tmpset0 __tmp__._1;
            _err = @:tmpset0 __tmp__._2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L275"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("write" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : go.Go.asInterface((new go._internal.net.Net_t_addrportudpaddr.T_addrPortUDPAddr(_addr?.__copy__()) : go._internal.net.Net_t_addrportudpaddr.T_addrPortUDPAddr), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_addrportudpaddrdott_addrportudpaddr.__type__godot_internaldotnetdotNet_t_addrportudpaddrdotT_addrPortUDPAddr), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L278"
        return { _0 : _n, _1 : _oobn, _2 : _err };
    }
    @:keep
    @:tdfield
    static public function writeMsgUDP( _c:go.Ref<go._internal.net.Net_udpconn.UDPConn>, _b:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _addr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_udpconn.UDPConn> = _c;
        var _n = (0 : go.GoInt), _oobn = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L259"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L260"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
                _n = __tmp__._0;
                _oobn = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        {
            var __tmp__ = _c._writeMsg(_b, _oob, _addr);
            _n = @:tmpset0 __tmp__._0;
            _oobn = @:tmpset0 __tmp__._1;
            _err = @:tmpset0 __tmp__._2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L263"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("write" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : _addr._opAddr(), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L266"
        return { _0 : _n, _1 : _oobn, _2 : _err };
    }
    @:keep
    @:tdfield
    static public function writeTo( _c:go.Ref<go._internal.net.Net_udpconn.UDPConn>, _b:go.Slice<go.GoUInt8>, _addr:go._internal.net.Net_addr.Addr):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_udpconn.UDPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L236"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L237"
            return { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = _addr;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpaddrdotudpaddr.__type__godot_internaldotnetdotNet_udpaddrdotUDPAddr })) : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>), _1 : false };
        }, _a = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L240"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L241"
            return { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((go.Go.setRef(({ op : ("write" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : _addr, err : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        var __tmp__ = _c._writeTo(_b, _a), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L244"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("write" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : _a._opAddr(), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L247"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function writeToUDPAddrPort( _c:go.Ref<go._internal.net.Net_udpconn.UDPConn>, _b:go.Slice<go.GoUInt8>, _addr:go._internal.net.netip.Netip_addrport.AddrPort):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_udpconn.UDPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L224"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L225"
            return { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        var __tmp__ = _c._writeToAddrPort(_b, _addr?.__copy__()), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L228"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("write" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : go.Go.asInterface((new go._internal.net.Net_t_addrportudpaddr.T_addrPortUDPAddr(_addr?.__copy__()) : go._internal.net.Net_t_addrportudpaddr.T_addrPortUDPAddr), _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_addrportudpaddrdott_addrportudpaddr.__type__godot_internaldotnetdotNet_t_addrportudpaddrdotT_addrPortUDPAddr), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L231"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function writeToUDP( _c:go.Ref<go._internal.net.Net_udpconn.UDPConn>, _b:go.Slice<go.GoUInt8>, _addr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_udpconn.UDPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L212"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L213"
            return { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        var __tmp__ = _c._writeTo(_b, _addr), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L216"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("write" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : _addr._opAddr(), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L219"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function readMsgUDPAddrPort( _c:go.Ref<go._internal.net.Net_udpconn.UDPConn>, _b:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go._internal.net.netip.Netip_addrport.AddrPort; var _4 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_udpconn.UDPConn> = _c;
        var _n = (0 : go.GoInt), _oobn = (0 : go.GoInt), _flags = (0 : go.GoInt), _addr = ({} : go._internal.net.netip.Netip_addrport.AddrPort), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L200"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L201"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go._internal.net.netip.Netip_addrport.AddrPort; var _4 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : (0 : go.GoInt), _3 : (new go._internal.net.netip.Netip_addrport.AddrPort() : go._internal.net.netip.Netip_addrport.AddrPort), _4 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
                _n = __tmp__._0;
                _oobn = __tmp__._1;
                _flags = __tmp__._2;
                _addr = __tmp__._3;
                _err = __tmp__._4;
                __tmp__;
            };
        };
        {
            var __tmp__ = _c._readMsg(_b, _oob);
            _n = @:tmpset0 __tmp__._0;
            _oobn = @:tmpset0 __tmp__._1;
            _flags = @:tmpset0 __tmp__._2;
            _addr = @:tmpset0 __tmp__._3?.__copy__();
            _err = @:tmpset0 __tmp__._4;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L204"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("read" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L207"
        return { _0 : _n, _1 : _oobn, _2 : _flags, _3 : _addr, _4 : _err };
    }
    @:keep
    @:tdfield
    static public function readMsgUDP( _c:go.Ref<go._internal.net.Net_udpconn.UDPConn>, _b:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>; var _4 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_udpconn.UDPConn> = _c;
        var _n = (0 : go.GoInt), _oobn = (0 : go.GoInt), _flags = (0 : go.GoInt), _addr = (null : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>), _err = (null : go.Error);
        var _ap:go._internal.net.netip.Netip_addrport.AddrPort = ({} : go._internal.net.netip.Netip_addrport.AddrPort);
        {
            var __tmp__ = _c.readMsgUDPAddrPort(_b, _oob);
            _n = @:tmpset0 __tmp__._0;
            _oobn = @:tmpset0 __tmp__._1;
            _flags = @:tmpset0 __tmp__._2;
            _ap = @:tmpset0 __tmp__._3?.__copy__();
            _err = @:tmpset0 __tmp__._4;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L192"
        if (_ap.isValid()) {
            _addr = go._internal.net.Net_udpaddrfromaddrport.uDPAddrFromAddrPort(_ap?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L195"
        return { _0 : _n, _1 : _oobn, _2 : _flags, _3 : _addr, _4 : _err };
    }
    @:keep
    @:tdfield
    static public function readFromUDPAddrPort( _c:go.Ref<go._internal.net.Net_udpconn.UDPConn>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go._internal.net.netip.Netip_addrport.AddrPort; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_udpconn.UDPConn> = _c;
        var _n = (0 : go.GoInt), _addr = ({} : go._internal.net.netip.Netip_addrport.AddrPort), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L172"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L173"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go._internal.net.netip.Netip_addrport.AddrPort; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (new go._internal.net.netip.Netip_addrport.AddrPort() : go._internal.net.netip.Netip_addrport.AddrPort), _2 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
                _n = __tmp__._0;
                _addr = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        {
            var __tmp__ = _c._readFromAddrPort(_b);
            _n = @:tmpset0 __tmp__._0;
            _addr = @:tmpset0 __tmp__._1?.__copy__();
            _err = @:tmpset0 __tmp__._2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L176"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("read" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L179"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go._internal.net.netip.Netip_addrport.AddrPort; var _2 : go.Error; } = { _0 : _n, _1 : _addr?.__copy__(), _2 : _err };
            _n = __tmp__._0;
            _addr = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function readFrom( _c:go.Ref<go._internal.net.Net_udpconn.UDPConn>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go._internal.net.Net_addr.Addr; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_udpconn.UDPConn> = _c;
        var __tmp__ = _c._readFromUDP(_b, (go.Go.setRef((new go._internal.net.Net_udpaddr.UDPAddr() : go._internal.net.Net_udpaddr.UDPAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpaddrdotudpaddr.__type__godot_internaldotnetdotNet_udpaddrdotUDPAddr })) : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>)), _n:go.GoInt = __tmp__._0, _addr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr> = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L159"
        if (({
            final value = _addr;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L161"
            return { _0 : _n, _1 : (null : go._internal.net.Net_addr.Addr), _2 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L163"
        return { _0 : _n, _1 : go.Go.asInterface(_addr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpaddrdotudpaddr.__type__godot_internaldotnetdotNet_udpaddrdotUDPAddr })), _2 : _err };
    }
    @:keep
    @:tdfield
    static public function _readFromUDP( _c:go.Ref<go._internal.net.Net_udpconn.UDPConn>, _b:go.Slice<go.GoUInt8>, _addr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr>):{ var _0 : go.GoInt; var _1 : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_udpconn.UDPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L146"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L147"
            return { _0 : (0 : go.GoInt), _1 : null, _2 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        var __tmp__ = _c._readFrom(_b, _addr), _n:go.GoInt = __tmp__._0, _addr:go.Ref<go._internal.net.Net_udpaddr.UDPAddr> = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L150"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("read" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L153"
        return { _0 : _n, _1 : _addr, _2 : _err };
    }
    @:keep
    @:tdfield
    static public function readFromUDP( _c:go.Ref<go._internal.net.Net_udpconn.UDPConn>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_udpconn.UDPConn> = _c;
        var _n = (0 : go.GoInt), _addr = (null : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L141"
        return _c._readFromUDP(_b, (go.Go.setRef((new go._internal.net.Net_udpaddr.UDPAddr() : go._internal.net.Net_udpaddr.UDPAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_udpaddrdotudpaddr.__type__godot_internaldotnetdotNet_udpaddrdotUDPAddr })) : go.Ref<go._internal.net.Net_udpaddr.UDPAddr>));
    }
    @:keep
    @:tdfield
    static public function syscallConn( _c:go.Ref<go._internal.net.Net_udpconn.UDPConn>):{ var _0 : go._internal.syscall.Syscall_rawconn.RawConn; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_udpconn.UDPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L129"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L130"
            return { _0 : (null : go._internal.syscall.Syscall_rawconn.RawConn), _1 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/udpsock.go#L132"
        return ({
            @:explicitConversion final __tmp__ = go._internal.net.Net__newrawconn._newRawConn((@:checkr _c ?? throw "null pointer dereference")._conn._fd);
            { _0 : go.Go.asInterface(__tmp__._0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_rawconndott_rawconn.__type__godot_internaldotnetdotNet_t_rawconndotT_rawConn })), _1 : __tmp__._1 };
        });
    }
    @:embedded
    @:embeddededffieldsffun
    public static function _ok( __self__:go._internal.net.Net_udpconn.UDPConn):Bool return @:_5 __self__._ok();
    @:embedded
    @:embeddededffieldsffun
    public static function write( __self__:go._internal.net.Net_udpconn.UDPConn, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.write(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setWriteDeadline( __self__:go._internal.net.Net_udpconn.UDPConn, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setWriteDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setWriteBuffer( __self__:go._internal.net.Net_udpconn.UDPConn, _0:go.GoInt):go.Error return @:_5 __self__.setWriteBuffer(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setReadDeadline( __self__:go._internal.net.Net_udpconn.UDPConn, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setReadDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setReadBuffer( __self__:go._internal.net.Net_udpconn.UDPConn, _0:go.GoInt):go.Error return @:_5 __self__.setReadBuffer(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setDeadline( __self__:go._internal.net.Net_udpconn.UDPConn, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function remoteAddr( __self__:go._internal.net.Net_udpconn.UDPConn):go._internal.net.Net_addr.Addr return @:_5 __self__.remoteAddr();
    @:embedded
    @:embeddededffieldsffun
    public static function read( __self__:go._internal.net.Net_udpconn.UDPConn, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.read(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function localAddr( __self__:go._internal.net.Net_udpconn.UDPConn):go._internal.net.Net_addr.Addr return @:_5 __self__.localAddr();
    @:embedded
    @:embeddededffieldsffun
    public static function file( __self__:go._internal.net.Net_udpconn.UDPConn):{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } return @:_5 __self__.file();
    @:embedded
    @:embeddededffieldsffun
    public static function close( __self__:go._internal.net.Net_udpconn.UDPConn):go.Error return @:_5 __self__.close();
}
