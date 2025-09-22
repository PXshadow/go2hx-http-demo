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
@:keep @:allow(go._internal.net.Net.IPConn_asInterface) class IPConn_static_extension {
    @:keep
    @:tdfield
    static public function _writeMsg( _c:go.Ref<go._internal.net.Net_ipconn.IPConn>, _b:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _addr:go.Ref<go._internal.net.Net_ipaddr.IPAddr>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_ipconn.IPConn> = _c;
        var _n = (0 : go.GoInt), _oobn = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L102"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._isConnected) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L103"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : go._internal.net.Net_errwritetoconnected.errWriteToConnected };
                _n = __tmp__._0;
                _oobn = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L105"
        if (({
            final value = _addr;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L106"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : go._internal.net.Net__errmissingaddress._errMissingAddress };
                _n = __tmp__._0;
                _oobn = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        var __tmp__ = _addr._sockaddr((@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._family), _sa:go._internal.syscall.Syscall_sockaddr.Sockaddr = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L109"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L110"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : _err };
                _n = __tmp__._0;
                _oobn = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L112"
        return ({
            @:explicitConversion final __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._conn._fd._writeMsg(_b, _oob, _sa);
            { _0 : __tmp__._0, _1 : __tmp__._1, _2 : __tmp__._2 };
        });
    }
    @:keep
    @:tdfield
    static public function _writeTo( _c:go.Ref<go._internal.net.Net_ipconn.IPConn>, _b:go.Slice<go.GoUInt8>, _addr:go.Ref<go._internal.net.Net_ipaddr.IPAddr>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_ipconn.IPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L88"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._isConnected) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L89"
            return { _0 : (0 : go.GoInt), _1 : go._internal.net.Net_errwritetoconnected.errWriteToConnected };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L91"
        if (({
            final value = _addr;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L92"
            return { _0 : (0 : go.GoInt), _1 : go._internal.net.Net__errmissingaddress._errMissingAddress };
        };
        var __tmp__ = _addr._sockaddr((@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._family), _sa:go._internal.syscall.Syscall_sockaddr.Sockaddr = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L95"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L96"
            return { _0 : (0 : go.GoInt), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L98"
        return (@:checkr _c ?? throw "null pointer dereference")._conn._fd._writeTo(_b, _sa);
    }
    @:keep
    @:tdfield
    static public function _readMsg( _c:go.Ref<go._internal.net.Net_ipconn.IPConn>, _b:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Ref<go._internal.net.Net_ipaddr.IPAddr>; var _4 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_ipconn.IPConn> = _c;
        var _n = (0 : go.GoInt), _oobn = (0 : go.GoInt), _flags = (0 : go.GoInt), _addr = (null : go.Ref<go._internal.net.Net_ipaddr.IPAddr>), _err = (null : go.Error);
        var _sa:go._internal.syscall.Syscall_sockaddr.Sockaddr = (null : go._internal.syscall.Syscall_sockaddr.Sockaddr);
        {
            var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._conn._fd._readMsg(_b, _oob, (0 : go.GoInt));
            _n = @:tmpset0 __tmp__._0;
            _oobn = @:tmpset0 __tmp__._1;
            _flags = @:tmpset0 __tmp__._2;
            _sa = @:tmpset0 __tmp__._3;
            _err = @:tmpset0 __tmp__._4;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L78"
        {
            final __type__ = _sa;
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet4dotsockaddrinet4.__type__godot_internaldotsyscalldotSyscall_sockaddrinet4dotSockaddrInet4 }))) {
                var _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4> = __type__ == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>) : __type__.__underlying__().value);
                _addr = (go.Go.setRef(({ iP : ((@:checkr _sa ?? throw "null pointer dereference").addr.__slice__((0 : go.GoInt)) : go.Slice<go.GoUInt8>) } : go._internal.net.Net_ipaddr.IPAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr })) : go.Ref<go._internal.net.Net_ipaddr.IPAddr>);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet6dotsockaddrinet6.__type__godot_internaldotsyscalldotSyscall_sockaddrinet6dotSockaddrInet6 }))) {
                var _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6> = __type__ == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>) : __type__.__underlying__().value);
                _addr = (go.Go.setRef(({ iP : ((@:checkr _sa ?? throw "null pointer dereference").addr.__slice__((0 : go.GoInt)) : go.Slice<go.GoUInt8>), zone : go._internal.net.Net__zonecache._zoneCache._name(((@:checkr _sa ?? throw "null pointer dereference").zoneId : go.GoInt))?.__copy__() } : go._internal.net.Net_ipaddr.IPAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr })) : go.Ref<go._internal.net.Net_ipaddr.IPAddr>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L84"
        return { _0 : _n, _1 : _oobn, _2 : _flags, _3 : _addr, _4 : _err };
    }
    @:keep
    @:tdfield
    static public function _readFrom( _c:go.Ref<go._internal.net.Net_ipconn.IPConn>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Ref<go._internal.net.Net_ipaddr.IPAddr>; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_ipconn.IPConn> = _c;
        var _addr:go.Ref<go._internal.net.Net_ipaddr.IPAddr> = (null : go.Ref<go._internal.net.Net_ipaddr.IPAddr>);
        var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._conn._fd._readFrom(_b), _n:go.GoInt = __tmp__._0, _sa:go._internal.syscall.Syscall_sockaddr.Sockaddr = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L50"
        {
            final __type__ = _sa;
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet4dotsockaddrinet4.__type__godot_internaldotsyscalldotSyscall_sockaddrinet4dotSockaddrInet4 }))) {
                var _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4> = __type__ == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>) : __type__.__underlying__().value);
                _addr = (go.Go.setRef(({ iP : ((@:checkr _sa ?? throw "null pointer dereference").addr.__slice__((0 : go.GoInt)) : go.Slice<go.GoUInt8>) } : go._internal.net.Net_ipaddr.IPAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr })) : go.Ref<go._internal.net.Net_ipaddr.IPAddr>);
                _n = go._internal.net.Net__stripipv4header._stripIPv4Header(_n, _b);
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrinet6dotsockaddrinet6.__type__godot_internaldotsyscalldotSyscall_sockaddrinet6dotSockaddrInet6 }))) {
                var _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6> = __type__ == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>) : __type__.__underlying__().value);
                _addr = (go.Go.setRef(({ iP : ((@:checkr _sa ?? throw "null pointer dereference").addr.__slice__((0 : go.GoInt)) : go.Slice<go.GoUInt8>), zone : go._internal.net.Net__zonecache._zoneCache._name(((@:checkr _sa ?? throw "null pointer dereference").zoneId : go.GoInt))?.__copy__() } : go._internal.net.Net_ipaddr.IPAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr })) : go.Ref<go._internal.net.Net_ipaddr.IPAddr>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock_posix.go#L57"
        return { _0 : _n, _1 : _addr, _2 : _err };
    }
    @:keep
    @:tdfield
    static public function writeMsgIP( _c:go.Ref<go._internal.net.Net_ipconn.IPConn>, _b:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _addr:go.Ref<go._internal.net.Net_ipaddr.IPAddr>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_ipconn.IPConn> = _c;
        var _n = (0 : go.GoInt), _oobn = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L192"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L193"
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
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L196"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("write" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : _addr._opAddr(), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L199"
        return { _0 : _n, _1 : _oobn, _2 : _err };
    }
    @:keep
    @:tdfield
    static public function writeTo( _c:go.Ref<go._internal.net.Net_ipconn.IPConn>, _b:go.Slice<go.GoUInt8>, _addr:go._internal.net.Net_addr.Addr):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_ipconn.IPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L171"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L172"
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
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr })) : go.Ref<go._internal.net.Net_ipaddr.IPAddr>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.net.Net_ipaddr.IPAddr>), _1 : false };
        }, _a = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L175"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L176"
            return { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((go.Go.setRef(({ op : ("write" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : _addr, err : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        var __tmp__ = _c._writeTo(_b, _a), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L179"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("write" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : _a._opAddr(), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L182"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function writeToIP( _c:go.Ref<go._internal.net.Net_ipconn.IPConn>, _b:go.Slice<go.GoUInt8>, _addr:go.Ref<go._internal.net.Net_ipaddr.IPAddr>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_ipconn.IPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L159"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L160"
            return { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        var __tmp__ = _c._writeTo(_b, _addr), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L163"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("write" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : _addr._opAddr(), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L166"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function readMsgIP( _c:go.Ref<go._internal.net.Net_ipconn.IPConn>, _b:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Ref<go._internal.net.Net_ipaddr.IPAddr>; var _4 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_ipconn.IPConn> = _c;
        var _n = (0 : go.GoInt), _oobn = (0 : go.GoInt), _flags = (0 : go.GoInt), _addr = (null : go.Ref<go._internal.net.Net_ipaddr.IPAddr>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L147"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L148"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Ref<go._internal.net.Net_ipaddr.IPAddr>; var _4 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : (0 : go.GoInt), _3 : null, _4 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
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
            _addr = @:tmpset0 __tmp__._3;
            _err = @:tmpset0 __tmp__._4;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L151"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("read" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L154"
        return { _0 : _n, _1 : _oobn, _2 : _flags, _3 : _addr, _4 : _err };
    }
    @:keep
    @:tdfield
    static public function readFrom( _c:go.Ref<go._internal.net.Net_ipconn.IPConn>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go._internal.net.Net_addr.Addr; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_ipconn.IPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L126"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L127"
            return { _0 : (0 : go.GoInt), _1 : (null : go._internal.net.Net_addr.Addr), _2 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        var __tmp__ = _c._readFrom(_b), _n:go.GoInt = __tmp__._0, _addr:go.Ref<go._internal.net.Net_ipaddr.IPAddr> = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L130"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("read" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L133"
        if (({
            final value = _addr;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L134"
            return { _0 : _n, _1 : (null : go._internal.net.Net_addr.Addr), _2 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L136"
        return { _0 : _n, _1 : go.Go.asInterface(_addr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipaddrdotipaddr.__type__godot_internaldotnetdotNet_ipaddrdotIPAddr })), _2 : _err };
    }
    @:keep
    @:tdfield
    static public function readFromIP( _c:go.Ref<go._internal.net.Net_ipconn.IPConn>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Ref<go._internal.net.Net_ipaddr.IPAddr>; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_ipconn.IPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L114"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L115"
            return { _0 : (0 : go.GoInt), _1 : null, _2 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        var __tmp__ = _c._readFrom(_b), _n:go.GoInt = __tmp__._0, _addr:go.Ref<go._internal.net.Net_ipaddr.IPAddr> = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L118"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("read" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L121"
        return { _0 : _n, _1 : _addr, _2 : _err };
    }
    @:keep
    @:tdfield
    static public function syscallConn( _c:go.Ref<go._internal.net.Net_ipconn.IPConn>):{ var _0 : go._internal.syscall.Syscall_rawconn.RawConn; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_ipconn.IPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L106"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L107"
            return { _0 : (null : go._internal.syscall.Syscall_rawconn.RawConn), _1 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/iprawsock.go#L109"
        return ({
            @:explicitConversion final __tmp__ = go._internal.net.Net__newrawconn._newRawConn((@:checkr _c ?? throw "null pointer dereference")._conn._fd);
            { _0 : go.Go.asInterface(__tmp__._0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_rawconndott_rawconn.__type__godot_internaldotnetdotNet_t_rawconndotT_rawConn })), _1 : __tmp__._1 };
        });
    }
    @:embedded
    @:embeddededffieldsffun
    public static function _ok( __self__:go._internal.net.Net_ipconn.IPConn):Bool return @:_5 __self__._ok();
    @:embedded
    @:embeddededffieldsffun
    public static function write( __self__:go._internal.net.Net_ipconn.IPConn, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.write(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setWriteDeadline( __self__:go._internal.net.Net_ipconn.IPConn, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setWriteDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setWriteBuffer( __self__:go._internal.net.Net_ipconn.IPConn, _0:go.GoInt):go.Error return @:_5 __self__.setWriteBuffer(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setReadDeadline( __self__:go._internal.net.Net_ipconn.IPConn, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setReadDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setReadBuffer( __self__:go._internal.net.Net_ipconn.IPConn, _0:go.GoInt):go.Error return @:_5 __self__.setReadBuffer(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setDeadline( __self__:go._internal.net.Net_ipconn.IPConn, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function remoteAddr( __self__:go._internal.net.Net_ipconn.IPConn):go._internal.net.Net_addr.Addr return @:_5 __self__.remoteAddr();
    @:embedded
    @:embeddededffieldsffun
    public static function read( __self__:go._internal.net.Net_ipconn.IPConn, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.read(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function localAddr( __self__:go._internal.net.Net_ipconn.IPConn):go._internal.net.Net_addr.Addr return @:_5 __self__.localAddr();
    @:embedded
    @:embeddededffieldsffun
    public static function file( __self__:go._internal.net.Net_ipconn.IPConn):{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } return @:_5 __self__.file();
    @:embedded
    @:embeddededffieldsffun
    public static function close( __self__:go._internal.net.Net_ipconn.IPConn):go.Error return @:_5 __self__.close();
}
