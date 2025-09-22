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
@:keep @:allow(go._internal.net.Net.TCPConn_asInterface) class TCPConn_static_extension {
    @:keep
    @:tdfield
    static public function _readFrom( _c:go.Ref<go._internal.net.Net_tcpconn.TCPConn>, _r:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_tcpconn.TCPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L48"
        {
            var __tmp__ = go._internal.net.Net__splice._splice((@:checkr _c ?? throw "null pointer dereference")._conn._fd, _r), _n:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1, _handled:Bool = __tmp__._2;
            if (_handled) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L49"
                return { _0 : _n, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L51"
        {
            var __tmp__ = go._internal.net.Net__sendfile._sendFile((@:checkr _c ?? throw "null pointer dereference")._conn._fd, _r), _n:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1, _handled:Bool = __tmp__._2;
            if (_handled) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L52"
                return { _0 : _n, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L54"
        return go._internal.net.Net__genericreadfrom._genericReadFrom(go.Go.asInterface(_c, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpconndottcpconn.__type__godot_internaldotnetdotNet_tcpconndotTCPConn })), _r);
    }
    @:keep
    @:tdfield
    static public function multipathTCP( _c:go.Ref<go._internal.net.Net_tcpconn.TCPConn>):{ var _0 : Bool; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_tcpconn.TCPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L232"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L233"
            return { _0 : false, _1 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L235"
        return { _0 : go._internal.net.Net__isusingmultipathtcp._isUsingMultipathTCP((@:checkr _c ?? throw "null pointer dereference")._conn._fd), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function setNoDelay( _c:go.Ref<go._internal.net.Net_tcpconn.TCPConn>, _noDelay:Bool):go.Error {
        @:recv var _c:go.Ref<go._internal.net.Net_tcpconn.TCPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L213"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L214"
            return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L216"
        {
            var _err = (go._internal.net.Net__setnodelay._setNoDelay((@:checkr _c ?? throw "null pointer dereference")._conn._fd, _noDelay) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L217"
                return go.Go.asInterface((go.Go.setRef(({ op : ("set" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L219"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function setKeepAlivePeriod( _c:go.Ref<go._internal.net.Net_tcpconn.TCPConn>, _d:go._internal.time.Time_duration.Duration):go.Error {
        @:recv var _c:go.Ref<go._internal.net.Net_tcpconn.TCPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L199"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L200"
            return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L202"
        {
            var _err = (go._internal.net.Net__setkeepaliveperiod._setKeepAlivePeriod((@:checkr _c ?? throw "null pointer dereference")._conn._fd, _d) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L203"
                return go.Go.asInterface((go.Go.setRef(({ op : ("set" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L205"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function setKeepAlive( _c:go.Ref<go._internal.net.Net_tcpconn.TCPConn>, _keepalive:Bool):go.Error {
        @:recv var _c:go.Ref<go._internal.net.Net_tcpconn.TCPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L188"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L189"
            return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L191"
        {
            var _err = (go._internal.net.Net__setkeepalive._setKeepAlive((@:checkr _c ?? throw "null pointer dereference")._conn._fd, _keepalive) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L192"
                return go.Go.asInterface((go.Go.setRef(({ op : ("set" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L194"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function setLinger( _c:go.Ref<go._internal.net.Net_tcpconn.TCPConn>, _sec:go.GoInt):go.Error {
        @:recv var _c:go.Ref<go._internal.net.Net_tcpconn.TCPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L176"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L177"
            return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L179"
        {
            var _err = (go._internal.net.Net__setlinger._setLinger((@:checkr _c ?? throw "null pointer dereference")._conn._fd, _sec) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L180"
                return go.Go.asInterface((go.Go.setRef(({ op : ("set" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L182"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function closeWrite( _c:go.Ref<go._internal.net.Net_tcpconn.TCPConn>):go.Error {
        @:recv var _c:go.Ref<go._internal.net.Net_tcpconn.TCPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L152"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L153"
            return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L155"
        {
            var _err = ((@:checkr _c ?? throw "null pointer dereference")._conn._fd._closeWrite() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L156"
                return go.Go.asInterface((go.Go.setRef(({ op : ("close" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L158"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function closeRead( _c:go.Ref<go._internal.net.Net_tcpconn.TCPConn>):go.Error {
        @:recv var _c:go.Ref<go._internal.net.Net_tcpconn.TCPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L140"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L141"
            return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L143"
        {
            var _err = ((@:checkr _c ?? throw "null pointer dereference")._conn._fd._closeRead() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L144"
                return go.Go.asInterface((go.Go.setRef(({ op : ("close" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L146"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function readFrom( _c:go.Ref<go._internal.net.Net_tcpconn.TCPConn>, _r:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_tcpconn.TCPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L127"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L128"
            return { _0 : (0i64 : go.GoInt64), _1 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        var __tmp__ = _c._readFrom(_r), _n:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L131"
        if (((_err != null) && (({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) != ({
            final __t__ = go._internal.io.Io_eof.eOF;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        })) : Bool)) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("readfrom" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L134"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function syscallConn( _c:go.Ref<go._internal.net.Net_tcpconn.TCPConn>):{ var _0 : go._internal.syscall.Syscall_rawconn.RawConn; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_tcpconn.TCPConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L119"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L120"
            return { _0 : (null : go._internal.syscall.Syscall_rawconn.RawConn), _1 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L122"
        return ({
            @:explicitConversion final __tmp__ = go._internal.net.Net__newrawconn._newRawConn((@:checkr _c ?? throw "null pointer dereference")._conn._fd);
            { _0 : go.Go.asInterface(__tmp__._0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_rawconndott_rawconn.__type__godot_internaldotnetdotNet_t_rawconndotT_rawConn })), _1 : __tmp__._1 };
        });
    }
    @:embedded
    @:embeddededffieldsffun
    public static function _ok( __self__:go._internal.net.Net_tcpconn.TCPConn):Bool return @:_5 __self__._ok();
    @:embedded
    @:embeddededffieldsffun
    public static function write( __self__:go._internal.net.Net_tcpconn.TCPConn, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.write(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setWriteDeadline( __self__:go._internal.net.Net_tcpconn.TCPConn, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setWriteDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setWriteBuffer( __self__:go._internal.net.Net_tcpconn.TCPConn, _0:go.GoInt):go.Error return @:_5 __self__.setWriteBuffer(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setReadDeadline( __self__:go._internal.net.Net_tcpconn.TCPConn, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setReadDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setReadBuffer( __self__:go._internal.net.Net_tcpconn.TCPConn, _0:go.GoInt):go.Error return @:_5 __self__.setReadBuffer(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function setDeadline( __self__:go._internal.net.Net_tcpconn.TCPConn, _0:go._internal.time.Time_time.Time):go.Error return @:_5 __self__.setDeadline(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function remoteAddr( __self__:go._internal.net.Net_tcpconn.TCPConn):go._internal.net.Net_addr.Addr return @:_5 __self__.remoteAddr();
    @:embedded
    @:embeddededffieldsffun
    public static function read( __self__:go._internal.net.Net_tcpconn.TCPConn, _0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_5 __self__.read(_0);
    @:embedded
    @:embeddededffieldsffun
    public static function localAddr( __self__:go._internal.net.Net_tcpconn.TCPConn):go._internal.net.Net_addr.Addr return @:_5 __self__.localAddr();
    @:embedded
    @:embeddededffieldsffun
    public static function file( __self__:go._internal.net.Net_tcpconn.TCPConn):{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } return @:_5 __self__.file();
    @:embedded
    @:embeddededffieldsffun
    public static function close( __self__:go._internal.net.Net_tcpconn.TCPConn):go.Error return @:_5 __self__.close();
}
