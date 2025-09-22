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
@:keep @:allow(go._internal.net.Net.T_conn_asInterface) class T_conn_static_extension {
    @:keep
    @:tdfield
    static public function file( _c:go.Ref<go._internal.net.Net_t_conn.T_conn>):{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_t_conn.T_conn> = _c;
        var _f = (null : go.Ref<go._internal.os.Os_file.File>), _err = (null : go.Error);
        {
            var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._fd._dup();
            _f = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L296"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("file" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L299"
        return { _0 : _f, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function setWriteBuffer( _c:go.Ref<go._internal.net.Net_t_conn.T_conn>, _bytes:go.GoInt):go.Error {
        @:recv var _c:go.Ref<go._internal.net.Net_t_conn.T_conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L278"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L279"
            return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L281"
        {
            var _err = (go._internal.net.Net__setwritebuffer._setWriteBuffer((@:checkr _c ?? throw "null pointer dereference")._fd, _bytes) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L282"
                return go.Go.asInterface((go.Go.setRef(({ op : ("set" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L284"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function setReadBuffer( _c:go.Ref<go._internal.net.Net_t_conn.T_conn>, _bytes:go.GoInt):go.Error {
        @:recv var _c:go.Ref<go._internal.net.Net_t_conn.T_conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L266"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L267"
            return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L269"
        {
            var _err = (go._internal.net.Net__setreadbuffer._setReadBuffer((@:checkr _c ?? throw "null pointer dereference")._fd, _bytes) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L270"
                return go.Go.asInterface((go.Go.setRef(({ op : ("set" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L272"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function setWriteDeadline( _c:go.Ref<go._internal.net.Net_t_conn.T_conn>, _t:go._internal.time.Time_time.Time):go.Error {
        @:recv var _c:go.Ref<go._internal.net.Net_t_conn.T_conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L254"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L255"
            return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L257"
        {
            var _err = ((@:checkr _c ?? throw "null pointer dereference")._fd.setWriteDeadline(_t?.__copy__()) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L258"
                return go.Go.asInterface((go.Go.setRef(({ op : ("set" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L260"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function setReadDeadline( _c:go.Ref<go._internal.net.Net_t_conn.T_conn>, _t:go._internal.time.Time_time.Time):go.Error {
        @:recv var _c:go.Ref<go._internal.net.Net_t_conn.T_conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L243"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L244"
            return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L246"
        {
            var _err = ((@:checkr _c ?? throw "null pointer dereference")._fd.setReadDeadline(_t?.__copy__()) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L247"
                return go.Go.asInterface((go.Go.setRef(({ op : ("set" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L249"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function setDeadline( _c:go.Ref<go._internal.net.Net_t_conn.T_conn>, _t:go._internal.time.Time_time.Time):go.Error {
        @:recv var _c:go.Ref<go._internal.net.Net_t_conn.T_conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L232"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L233"
            return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L235"
        {
            var _err = ((@:checkr _c ?? throw "null pointer dereference")._fd.setDeadline(_t?.__copy__()) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L236"
                return go.Go.asInterface((go.Go.setRef(({ op : ("set" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L238"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function remoteAddr( _c:go.Ref<go._internal.net.Net_t_conn.T_conn>):go._internal.net.Net_addr.Addr {
        @:recv var _c:go.Ref<go._internal.net.Net_t_conn.T_conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L224"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L225"
            return (null : go._internal.net.Net_addr.Addr);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L227"
        return (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._raddr;
    }
    @:keep
    @:tdfield
    static public function localAddr( _c:go.Ref<go._internal.net.Net_t_conn.T_conn>):go._internal.net.Net_addr.Addr {
        @:recv var _c:go.Ref<go._internal.net.Net_t_conn.T_conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L214"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L215"
            return (null : go._internal.net.Net_addr.Addr);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L217"
        return (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr;
    }
    @:keep
    @:tdfield
    static public function close( _c:go.Ref<go._internal.net.Net_t_conn.T_conn>):go.Error {
        @:recv var _c:go.Ref<go._internal.net.Net_t_conn.T_conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L200"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L201"
            return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
        };
        var _err = ((@:checkr _c ?? throw "null pointer dereference")._fd.close() : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L204"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("close" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L207"
        return _err;
    }
    @:keep
    @:tdfield
    static public function write( _c:go.Ref<go._internal.net.Net_t_conn.T_conn>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_t_conn.T_conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L188"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L189"
            return { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._fd.write(_b), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L192"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("write" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L195"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function read( _c:go.Ref<go._internal.net.Net_t_conn.T_conn>, _b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.Net_t_conn.T_conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L176"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L177"
            return { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        var __tmp__ = (@:checkr _c ?? throw "null pointer dereference")._fd.read(_b), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L180"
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
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("read" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L183"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function _ok( _c:go.Ref<go._internal.net.Net_t_conn.T_conn>):Bool {
        @:recv var _c:go.Ref<go._internal.net.Net_t_conn.T_conn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net.go#L170"
        return (({
            final value = _c;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && ({
            final value = (@:checkr _c ?? throw "null pointer dereference")._fd;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) : Bool);
    }
}
