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
@:keep @:allow(go._internal.net.Net.UnixConn_asInterface) class UnixConn_static_extension {
    @:keep
    @:tdfield
    static public function _writeMsg( _c:go.Ref<go._internal.net.Net_unixconn.UnixConn>, _b:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _addr:go.Ref<go._internal.net.Net_unixaddr.UnixAddr>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_unixconn.UnixConn> = _c;
        var _n = (0 : go.GoInt), _oobn = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L144"
        if ((((@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._sotype == (2 : go.GoInt)) && (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._isConnected : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L145"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : go._internal.net.Net_errwritetoconnected.errWriteToConnected };
                _n = __tmp__._0;
                _oobn = __tmp__._1;
                _err = __tmp__._2;
                __tmp__;
            };
        };
        var _sa:go._internal.syscall.Syscall_sockaddr.Sockaddr = (null : go._internal.syscall.Syscall_sockaddr.Sockaddr);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L148"
        if (({
            final value = _addr;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L149"
            if ((@:checkr _addr ?? throw "null pointer dereference").net != (go._internal.net.Net__sotypetonet._sotypeToNet((@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._sotype))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L150"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : go.Go.asInterface((new go.GoUIntptr(97) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
                    _n = __tmp__._0;
                    _oobn = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
            };
            _sa = new go.AnyInterface(go.Go.asInterface((go.Go.setRef(({ name : (@:checkr _addr ?? throw "null pointer dereference").name?.__copy__() } : go._internal.syscall.Syscall_sockaddrunix.SockaddrUnix), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrunixdotsockaddrunix.__type__godot_internaldotsyscalldotSyscall_sockaddrunixdotSockaddrUnix })) : go.Ref<go._internal.syscall.Syscall_sockaddrunix.SockaddrUnix>), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrunixdotsockaddrunix.__type__godot_internaldotsyscalldotSyscall_sockaddrunixdotSockaddrUnix), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrunixdotsockaddrunix.__type__godot_internaldotsyscalldotSyscall_sockaddrunixdotSockaddrUnix })));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L154"
        return ({
            @:explicitConversion final __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._conn._fd._writeMsg(_b, _oob, _sa);
            { _0 : __tmp__._0, _1 : __tmp__._1, _2 : __tmp__._2 };
        });
    }
    @:keep
    @:tdfield
    static public function _writeTo( _c:go.Ref<go._internal.net.Net_unixconn.UnixConn>, _b:go.Slice<go.GoUInt8>, _addr:go.Ref<go._internal.net.Net_unixaddr.UnixAddr>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_unixconn.UnixConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L130"
        if ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._isConnected) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L131"
            return { _0 : (0 : go.GoInt), _1 : go._internal.net.Net_errwritetoconnected.errWriteToConnected };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L133"
        if (({
            final value = _addr;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L134"
            return { _0 : (0 : go.GoInt), _1 : go._internal.net.Net__errmissingaddress._errMissingAddress };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L136"
        if ((@:checkr _addr ?? throw "null pointer dereference").net != (go._internal.net.Net__sotypetonet._sotypeToNet((@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._sotype))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L137"
            return { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((new go.GoUIntptr(97) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        var _sa = (go.Go.setRef(({ name : (@:checkr _addr ?? throw "null pointer dereference").name?.__copy__() } : go._internal.syscall.Syscall_sockaddrunix.SockaddrUnix), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrunixdotsockaddrunix.__type__godot_internaldotsyscalldotSyscall_sockaddrunixdotSockaddrUnix })) : go.Ref<go._internal.syscall.Syscall_sockaddrunix.SockaddrUnix>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L140"
        return (@:checkr _c ?? throw "null pointer dereference")._conn._fd._writeTo(_b, new go.AnyInterface(go.Go.asInterface(_sa, _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrunixdotsockaddrunix.__type__godot_internaldotsyscalldotSyscall_sockaddrunixdotSockaddrUnix), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrunixdotsockaddrunix.__type__godot_internaldotsyscalldotSyscall_sockaddrunixdotSockaddrUnix }))));
    }
    @:keep
    @:tdfield
    static public function _readMsg( _c:go.Ref<go._internal.net.Net_unixconn.UnixConn>, _b:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>; var _4 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_unixconn.UnixConn> = _c;
        var _n = (0 : go.GoInt), _oobn = (0 : go.GoInt), _flags = (0 : go.GoInt), _addr = (null : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>), _err = (null : go.Error);
        var _sa:go._internal.syscall.Syscall_sockaddr.Sockaddr = (null : go._internal.syscall.Syscall_sockaddr.Sockaddr);
        {
            var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._conn._fd._readMsg(_b, _oob, (0 : go.GoInt));
            _n = @:tmpset0 __tmp__._0;
            _oobn = @:tmpset0 __tmp__._1;
            _flags = @:tmpset0 __tmp__._2;
            _sa = @:tmpset0 __tmp__._3;
            _err = @:tmpset0 __tmp__._4;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L116"
        if (((true && _err == null : Bool) && (_oobn > (0 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L117"
            go._internal.net.Net__setreadmsgcloseonexec._setReadMsgCloseOnExec((_oob.__slice__(0, _oobn) : go.Slice<go.GoUInt8>));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L120"
        {
            final __type__ = _sa;
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrunixdotsockaddrunix.__type__godot_internaldotsyscalldotSyscall_sockaddrunixdotSockaddrUnix }))) {
                var _sa:go.Ref<go._internal.syscall.Syscall_sockaddrunix.SockaddrUnix> = __type__ == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrunix.SockaddrUnix>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrunix.SockaddrUnix>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrunix.SockaddrUnix>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L122"
                if ((@:checkr _sa ?? throw "null pointer dereference").name != ((go.Go.str() : go.GoString))) {
                    _addr = (go.Go.setRef(({ name : (@:checkr _sa ?? throw "null pointer dereference").name?.__copy__(), net : go._internal.net.Net__sotypetonet._sotypeToNet((@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._sotype)?.__copy__() } : go._internal.net.Net_unixaddr.UnixAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixaddrdotunixaddr.__type__godot_internaldotnetdotNet_unixaddrdotUnixAddr })) : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L126"
        return { _0 : _n, _1 : _oobn, _2 : _flags, _3 : _addr, _4 : _err };
    }
    @:keep
    @:tdfield
    static public function _readFrom( _c:go.Ref<go._internal.net.Net_unixconn.UnixConn>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_unixconn.UnixConn> = _c;
        var _addr:go.Ref<go._internal.net.Net_unixaddr.UnixAddr> = (null : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>);
        var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._conn._fd._readFrom(_b), _n:go.GoInt = __tmp__._0, _sa:go._internal.syscall.Syscall_sockaddr.Sockaddr = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L104"
        {
            final __type__ = _sa;
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_sockaddrunixdotsockaddrunix.__type__godot_internaldotsyscalldotSyscall_sockaddrunixdotSockaddrUnix }))) {
                var _sa:go.Ref<go._internal.syscall.Syscall_sockaddrunix.SockaddrUnix> = __type__ == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrunix.SockaddrUnix>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrunix.SockaddrUnix>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.syscall.Syscall_sockaddrunix.SockaddrUnix>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L106"
                if ((@:checkr _sa ?? throw "null pointer dereference").name != ((go.Go.str() : go.GoString))) {
                    _addr = (go.Go.setRef(({ name : (@:checkr _sa ?? throw "null pointer dereference").name?.__copy__(), net : go._internal.net.Net__sotypetonet._sotypeToNet((@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._sotype)?.__copy__() } : go._internal.net.Net_unixaddr.UnixAddr), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixaddrdotunixaddr.__type__godot_internaldotnetdotNet_unixaddrdotUnixAddr })) : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L110"
        return { _0 : _n, _1 : _addr, _2 : _err };
    }
    @:keep
    @:tdfield
    static public function writeMsgUnix( _c:go.Ref<go._internal.net.Net_unixconn.UnixConn>, _b:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _addr:go.Ref<go._internal.net.Net_unixaddr.UnixAddr>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_unixconn.UnixConn> = _c;
        var _n = (0 : go.GoInt), _oobn = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L185"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L186"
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
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L189"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("write" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : _addr._opAddr(), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L192"
        return { _0 : _n, _1 : _oobn, _2 : _err };
    }
    @:keep
    @:tdfield
    static public function writeTo( _c:go.Ref<go._internal.net.Net_unixconn.UnixConn>, _b:go.Slice<go.GoUInt8>, _addr:go._internal.net.Net_addr.Addr):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_unixconn.UnixConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L164"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L165"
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
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixaddrdotunixaddr.__type__godot_internaldotnetdotNet_unixaddrdotUnixAddr })) : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>), _1 : false };
        }, _a = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L168"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L169"
            return { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((go.Go.setRef(({ op : ("write" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : _addr, err : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        var __tmp__ = _c._writeTo(_b, _a), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L172"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("write" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : _a._opAddr(), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L175"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function writeToUnix( _c:go.Ref<go._internal.net.Net_unixconn.UnixConn>, _b:go.Slice<go.GoUInt8>, _addr:go.Ref<go._internal.net.Net_unixaddr.UnixAddr>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_unixconn.UnixConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L152"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L153"
            return { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        var __tmp__ = _c._writeTo(_b, _addr), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L156"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("write" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : _addr._opAddr(), err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L159"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function readMsgUnix( _c:go.Ref<go._internal.net.Net_unixconn.UnixConn>, _b:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>; var _4 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_unixconn.UnixConn> = _c;
        var _n = (0 : go.GoInt), _oobn = (0 : go.GoInt), _flags = (0 : go.GoInt), _addr = (null : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L140"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L141"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>; var _4 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : (0 : go.GoInt), _3 : null, _4 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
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
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L144"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("read" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L147"
        return { _0 : _n, _1 : _oobn, _2 : _flags, _3 : _addr, _4 : _err };
    }
    @:keep
    @:tdfield
    static public function readFrom( _c:go.Ref<go._internal.net.Net_unixconn.UnixConn>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go._internal.net.Net_addr.Addr; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_unixconn.UnixConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L119"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L120"
            return { _0 : (0 : go.GoInt), _1 : (null : go._internal.net.Net_addr.Addr), _2 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        var __tmp__ = _c._readFrom(_b), _n:go.GoInt = __tmp__._0, _addr:go.Ref<go._internal.net.Net_unixaddr.UnixAddr> = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L123"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("read" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L126"
        if (({
            final value = _addr;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L127"
            return { _0 : _n, _1 : (null : go._internal.net.Net_addr.Addr), _2 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L129"
        return { _0 : _n, _1 : go.Go.asInterface(_addr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixaddrdotunixaddr.__type__godot_internaldotnetdotNet_unixaddrdotUnixAddr })), _2 : _err };
    }
    @:keep
    @:tdfield
    static public function readFromUnix( _c:go.Ref<go._internal.net.Net_unixconn.UnixConn>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Ref<go._internal.net.Net_unixaddr.UnixAddr>; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_unixconn.UnixConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L107"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L108"
            return { _0 : (0 : go.GoInt), _1 : null, _2 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        var __tmp__ = _c._readFrom(_b), _n:go.GoInt = __tmp__._0, _addr:go.Ref<go._internal.net.Net_unixaddr.UnixAddr> = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L111"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("read" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L114"
        return { _0 : _n, _1 : _addr, _2 : _err };
    }
    @:keep
    @:tdfield
    static public function closeWrite( _c:go.Ref<go._internal.net.Net_unixconn.UnixConn>):go.Error {
        @:recv var _c:go.Ref<go._internal.net.Net_unixconn.UnixConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L96"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L97"
            return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L99"
        {
            var _err = ((@:checkr _c ?? throw "null pointer dereference")._conn._fd._closeWrite() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L100"
                return go.Go.asInterface((go.Go.setRef(({ op : ("close" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L102"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function closeRead( _c:go.Ref<go._internal.net.Net_unixconn.UnixConn>):go.Error {
        @:recv var _c:go.Ref<go._internal.net.Net_unixconn.UnixConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L84"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L85"
            return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L87"
        {
            var _err = ((@:checkr _c ?? throw "null pointer dereference")._conn._fd._closeRead() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L88"
                return go.Go.asInterface((go.Go.setRef(({ op : ("close" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L90"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function syscallConn( _c:go.Ref<go._internal.net.Net_unixconn.UnixConn>):{ var _0 : go._internal.syscall.Syscall_rawconn.RawConn; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_unixconn.UnixConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L75"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L76"
            return { _0 : (null : go._internal.syscall.Syscall_rawconn.RawConn), _1 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L78"
        return ({
            @:explicitConversion final __tmp__ = go._internal.net.Net__newrawconn._newRawConn((@:checkr _c ?? throw "null pointer dereference")._conn._fd);
            { _0 : go.Go.asInterface(__tmp__._0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_rawconndott_rawconn.__type__godot_internaldotnetdotNet_t_rawconndotT_rawConn })), _1 : __tmp__._1 };
        });
    }
    @:embedded
    @:embeddededffieldsffun
    public static function _ok( __self__:go._internal.net.Net_unixconn.UnixConn):Bool return @:_5 __self__._ok();
    @:embedded
    @:embeddededffieldsffun
    public static function write( __self__:go._internal.net.Net_unixconn.UnixConn, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.write(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setWriteDeadline( __self__:go._internal.net.Net_unixconn.UnixConn, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setWriteDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setWriteBuffer( __self__:go._internal.net.Net_unixconn.UnixConn, _0:go.GoInt):go.Error return @:_5 __self__.setWriteBuffer(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setReadDeadline( __self__:go._internal.net.Net_unixconn.UnixConn, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setReadDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setReadBuffer( __self__:go._internal.net.Net_unixconn.UnixConn, _0:go.GoInt):go.Error return @:_5 __self__.setReadBuffer(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setDeadline( __self__:go._internal.net.Net_unixconn.UnixConn, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function remoteAddr( __self__:go._internal.net.Net_unixconn.UnixConn):go._internal.net.Net_addr.Addr return @:_5 __self__.remoteAddr();
    @:embedded
    @:embeddededffieldsffun
    public static function read( __self__:go._internal.net.Net_unixconn.UnixConn, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.read(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function localAddr( __self__:go._internal.net.Net_unixconn.UnixConn):go._internal.net.Net_addr.Addr return @:_5 __self__.localAddr();
    @:embedded
    @:embeddededffieldsffun
    public static function file( __self__:go._internal.net.Net_unixconn.UnixConn):{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } return @:_5 __self__.file();
    @:embedded
    @:embeddededffieldsffun
    public static function close( __self__:go._internal.net.Net_unixconn.UnixConn):go.Error return @:_5 __self__.close();
}
