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
@:keep @:allow(go._internal.net.Net.TCPListener_asInterface) class TCPListener_static_extension {
    @:keep
    @:tdfield
    static public function _file( _ln:go.Ref<go._internal.net.Net_tcplistener.TCPListener>):{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } {
        @:recv var _ln:go.Ref<go._internal.net.Net_tcplistener.TCPListener> = _ln;
        var __tmp__ = (@:checkr _ln ?? throw "null pointer dereference")._fd._dup(), _f:go.Ref<go._internal.os.Os_file.File> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L165"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L166"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L168"
        return { _0 : _f, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _close( _ln:go.Ref<go._internal.net.Net_tcplistener.TCPListener>):go.Error {
        @:recv var _ln:go.Ref<go._internal.net.Net_tcplistener.TCPListener> = _ln;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L160"
        return (@:checkr _ln ?? throw "null pointer dereference")._fd.close();
    }
    @:keep
    @:tdfield
    static public function _accept( _ln:go.Ref<go._internal.net.Net_tcplistener.TCPListener>):{ var _0 : go.Ref<go._internal.net.Net_tcpconn.TCPConn>; var _1 : go.Error; } {
        @:recv var _ln:go.Ref<go._internal.net.Net_tcplistener.TCPListener> = _ln;
        var __tmp__ = (@:checkr _ln ?? throw "null pointer dereference")._fd._accept(), _fd:go.Ref<go._internal.net.Net_t_netfd.T_netFD> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L153"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L154"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L156"
        return { _0 : go._internal.net.Net__newtcpconn._newTCPConn(_fd, (@:checkr _ln ?? throw "null pointer dereference")._lc.keepAlive, null), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _ok( _ln:go.Ref<go._internal.net.Net_tcplistener.TCPListener>):Bool {
        @:recv var _ln:go.Ref<go._internal.net.Net_tcplistener.TCPListener> = _ln;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock_posix.go#L149"
        return (({
            final value = _ln;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && ({
            final value = (@:checkr _ln ?? throw "null pointer dereference")._fd;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) : Bool);
    }
    @:keep
    @:tdfield
    static public function file( _l:go.Ref<go._internal.net.Net_tcplistener.TCPListener>):{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } {
        @:recv var _l:go.Ref<go._internal.net.Net_tcplistener.TCPListener> = _l;
        var _f = (null : go.Ref<go._internal.os.Os_file.File>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L359"
        if (!_l._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L360"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } = { _0 : null, _1 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
                _f = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        {
            var __tmp__ = _l._file();
            _f = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L363"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L364"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } = { _0 : null, _1 : go.Go.asInterface((go.Go.setRef(({ op : ("file" : go.GoString), net : (@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : (@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
                _f = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L366"
        return { _0 : _f, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function setDeadline( _l:go.Ref<go._internal.net.Net_tcplistener.TCPListener>, _t:go._internal.time.Time_time.Time):go.Error {
        @:recv var _l:go.Ref<go._internal.net.Net_tcplistener.TCPListener> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L342"
        if (!_l._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L343"
            return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L345"
        {
            var _err = ((@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._pfd.setDeadline(_t?.__copy__()) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L346"
                return go.Go.asInterface((go.Go.setRef(({ op : ("set" : go.GoString), net : (@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : (@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L348"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function addr( _l:go.Ref<go._internal.net.Net_tcplistener.TCPListener>):go._internal.net.Net_addr.Addr {
        @:recv var _l:go.Ref<go._internal.net.Net_tcplistener.TCPListener> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L337"
        return (@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr;
    }
    @:keep
    @:tdfield
    static public function close( _l:go.Ref<go._internal.net.Net_tcplistener.TCPListener>):go.Error {
        @:recv var _l:go.Ref<go._internal.net.Net_tcplistener.TCPListener> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L325"
        if (!_l._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L326"
            return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L328"
        {
            var _err = (_l._close() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L329"
                return go.Go.asInterface((go.Go.setRef(({ op : ("close" : go.GoString), net : (@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : (@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L331"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function accept( _l:go.Ref<go._internal.net.Net_tcplistener.TCPListener>):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } {
        @:recv var _l:go.Ref<go._internal.net.Net_tcplistener.TCPListener> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L312"
        if (!_l._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L313"
            return { _0 : (null : go._internal.net.Net_conn.Conn), _1 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        var __tmp__ = _l._accept(), _c:go.Ref<go._internal.net.Net_tcpconn.TCPConn> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L316"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L317"
            return { _0 : (null : go._internal.net.Net_conn.Conn), _1 : go.Go.asInterface((go.Go.setRef(({ op : ("accept" : go.GoString), net : (@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : (@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L319"
        return { _0 : go.Go.asInterface(_c, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_tcpconndottcpconn.__type__godot_internaldotnetdotNet_tcpconndotTCPConn })), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function acceptTCP( _l:go.Ref<go._internal.net.Net_tcplistener.TCPListener>):{ var _0 : go.Ref<go._internal.net.Net_tcpconn.TCPConn>; var _1 : go.Error; } {
        @:recv var _l:go.Ref<go._internal.net.Net_tcplistener.TCPListener> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L299"
        if (!_l._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L300"
            return { _0 : null, _1 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        var __tmp__ = _l._accept(), _c:go.Ref<go._internal.net.Net_tcpconn.TCPConn> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L303"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L304"
            return { _0 : null, _1 : go.Go.asInterface((go.Go.setRef(({ op : ("accept" : go.GoString), net : (@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : (@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L306"
        return { _0 : _c, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function syscallConn( _l:go.Ref<go._internal.net.Net_tcplistener.TCPListener>):{ var _0 : go._internal.syscall.Syscall_rawconn.RawConn; var _1 : go.Error; } {
        @:recv var _l:go.Ref<go._internal.net.Net_tcplistener.TCPListener> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L290"
        if (!_l._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L291"
            return { _0 : (null : go._internal.syscall.Syscall_rawconn.RawConn), _1 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/tcpsock.go#L293"
        return ({
            @:explicitConversion final __tmp__ = go._internal.net.Net__newrawlistener._newRawListener((@:checkr _l ?? throw "null pointer dereference")._fd);
            { _0 : go.Go.asInterface(__tmp__._0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_rawlistenerdott_rawlistener.__type__godot_internaldotnetdotNet_t_rawlistenerdotT_rawListener })), _1 : __tmp__._1 };
        });
    }
}
