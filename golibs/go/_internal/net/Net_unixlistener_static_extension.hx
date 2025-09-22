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
@:keep @:allow(go._internal.net.Net.UnixListener_asInterface) class UnixListener_static_extension {
    @:keep
    @:tdfield
    static public function setUnlinkOnClose( _l:go.Ref<go._internal.net.Net_unixlistener.UnixListener>, _unlink:Bool):Void {
        @:recv var _l:go.Ref<go._internal.net.Net_unixlistener.UnixListener> = _l;
        (@:checkr _l ?? throw "null pointer dereference")._unlink = _unlink;
    }
    @:keep
    @:tdfield
    static public function _file( _ln:go.Ref<go._internal.net.Net_unixlistener.UnixListener>):{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } {
        @:recv var _ln:go.Ref<go._internal.net.Net_unixlistener.UnixListener> = _ln;
        var __tmp__ = (@:checkr _ln ?? throw "null pointer dereference")._fd._dup(), _f:go.Ref<go._internal.os.Os_file.File> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L201"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L202"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L204"
        return { _0 : _f, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _close( _ln:go.Ref<go._internal.net.Net_unixlistener.UnixListener>):go.Error {
        @:recv var _ln:go.Ref<go._internal.net.Net_unixlistener.UnixListener> = _ln;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L191"
        (@:checkr _ln ?? throw "null pointer dereference")._unlinkOnce.do_(function():Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L192"
            if ((((@:checkr _ln ?? throw "null pointer dereference")._path[(0 : go.GoInt)] != (64 : go.GoUInt8)) && (@:checkr _ln ?? throw "null pointer dereference")._unlink : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L193"
                go._internal.syscall.Syscall_unlink.unlink((@:checkr _ln ?? throw "null pointer dereference")._path?.__copy__());
            };
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L196"
        return (@:checkr _ln ?? throw "null pointer dereference")._fd.close();
    }
    @:keep
    @:tdfield
    static public function _accept( _ln:go.Ref<go._internal.net.Net_unixlistener.UnixListener>):{ var _0 : go.Ref<go._internal.net.Net_unixconn.UnixConn>; var _1 : go.Error; } {
        @:recv var _ln:go.Ref<go._internal.net.Net_unixlistener.UnixListener> = _ln;
        var __tmp__ = (@:checkr _ln ?? throw "null pointer dereference")._fd._accept(), _fd:go.Ref<go._internal.net.Net_t_netfd.T_netFD> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L173"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L174"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock_posix.go#L176"
        return { _0 : go._internal.net.Net__newunixconn._newUnixConn(_fd), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function file( _l:go.Ref<go._internal.net.Net_unixlistener.UnixListener>):{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } {
        @:recv var _l:go.Ref<go._internal.net.Net_unixlistener.UnixListener> = _l;
        var _f = (null : go.Ref<go._internal.os.Os_file.File>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L304"
        if (!_l._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L305"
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
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L308"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("file" : go.GoString), net : (@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : (@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L311"
        return { _0 : _f, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function setDeadline( _l:go.Ref<go._internal.net.Net_unixlistener.UnixListener>, _t:go._internal.time.Time_time.Time):go.Error {
        @:recv var _l:go.Ref<go._internal.net.Net_unixlistener.UnixListener> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L287"
        if (!_l._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L288"
            return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L290"
        {
            var _err = ((@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._pfd.setDeadline(_t?.__copy__()) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L291"
                return go.Go.asInterface((go.Go.setRef(({ op : ("set" : go.GoString), net : (@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : (@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L293"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function addr( _l:go.Ref<go._internal.net.Net_unixlistener.UnixListener>):go._internal.net.Net_addr.Addr {
        @:recv var _l:go.Ref<go._internal.net.Net_unixlistener.UnixListener> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L282"
        return (@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr;
    }
    @:keep
    @:tdfield
    static public function close( _l:go.Ref<go._internal.net.Net_unixlistener.UnixListener>):go.Error {
        @:recv var _l:go.Ref<go._internal.net.Net_unixlistener.UnixListener> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L270"
        if (!_l._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L271"
            return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L273"
        {
            var _err = (_l._close() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L274"
                return go.Go.asInterface((go.Go.setRef(({ op : ("close" : go.GoString), net : (@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : (@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L276"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function accept( _l:go.Ref<go._internal.net.Net_unixlistener.UnixListener>):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } {
        @:recv var _l:go.Ref<go._internal.net.Net_unixlistener.UnixListener> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L257"
        if (!_l._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L258"
            return { _0 : (null : go._internal.net.Net_conn.Conn), _1 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        var __tmp__ = _l._accept(), _c:go.Ref<go._internal.net.Net_unixconn.UnixConn> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L261"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L262"
            return { _0 : (null : go._internal.net.Net_conn.Conn), _1 : go.Go.asInterface((go.Go.setRef(({ op : ("accept" : go.GoString), net : (@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : (@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L264"
        return { _0 : go.Go.asInterface(_c, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_unixconndotunixconn.__type__godot_internaldotnetdotNet_unixconndotUnixConn })), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function acceptUnix( _l:go.Ref<go._internal.net.Net_unixlistener.UnixListener>):{ var _0 : go.Ref<go._internal.net.Net_unixconn.UnixConn>; var _1 : go.Error; } {
        @:recv var _l:go.Ref<go._internal.net.Net_unixlistener.UnixListener> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L244"
        if (!_l._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L245"
            return { _0 : null, _1 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        var __tmp__ = _l._accept(), _c:go.Ref<go._internal.net.Net_unixconn.UnixConn> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L248"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L249"
            return { _0 : null, _1 : go.Go.asInterface((go.Go.setRef(({ op : ("accept" : go.GoString), net : (@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : (@:checkr (@:checkr _l ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L251"
        return { _0 : _c, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function syscallConn( _l:go.Ref<go._internal.net.Net_unixlistener.UnixListener>):{ var _0 : go._internal.syscall.Syscall_rawconn.RawConn; var _1 : go.Error; } {
        @:recv var _l:go.Ref<go._internal.net.Net_unixlistener.UnixListener> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L235"
        if (!_l._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L236"
            return { _0 : (null : go._internal.syscall.Syscall_rawconn.RawConn), _1 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L238"
        return ({
            @:explicitConversion final __tmp__ = go._internal.net.Net__newrawlistener._newRawListener((@:checkr _l ?? throw "null pointer dereference")._fd);
            { _0 : go.Go.asInterface(__tmp__._0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_rawlistenerdott_rawlistener.__type__godot_internaldotnetdotNet_t_rawlistenerdotT_rawListener })), _1 : __tmp__._1 };
        });
    }
    @:keep
    @:tdfield
    static public function _ok( _ln:go.Ref<go._internal.net.Net_unixlistener.UnixListener>):Bool {
        @:recv var _ln:go.Ref<go._internal.net.Net_unixlistener.UnixListener> = _ln;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/unixsock.go#L227"
        return (({
            final value = _ln;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && ({
            final value = (@:checkr _ln ?? throw "null pointer dereference")._fd;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) : Bool);
    }
}
