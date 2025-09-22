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
@:keep @:allow(go._internal.net.Net.T_rawConn_asInterface) class T_rawConn_static_extension {
    @:keep
    @:tdfield
    static public function pollFD( _c:go.Ref<go._internal.net.Net_t_rawconn.T_rawConn>):go.Ref<go._internal.internal.poll.Poll_fd.FD> {
        @:recv var _c:go.Ref<go._internal.net.Net_t_rawconn.T_rawConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/rawconn.go#L72"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/rawconn.go#L73"
            return null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/rawconn.go#L75"
        return (go.Go.setRef((@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._pfd, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotinternaldotpolldotpoll_fddotfd.__type__godot_internaldotinternaldotpolldotPoll_fddotFD })) : go.Ref<go._internal.internal.poll.Poll_fd.FD>);
    }
    @:keep
    @:tdfield
    static public function write( _c:go.Ref<go._internal.net.Net_t_rawconn.T_rawConn>, _f:go.GoUIntptr -> Bool):go.Error {
        @:recv var _c:go.Ref<go._internal.net.Net_t_rawconn.T_rawConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/rawconn.go#L53"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/rawconn.go#L54"
            return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
        };
        var _err = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._pfd.rawWrite(_f) : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/rawconn.go#L57"
        go._internal.runtime.Runtime_keepalive.keepAlive(new go.AnyInterface(go.Go.asInterface((@:checkr _c ?? throw "null pointer dereference")._fd, _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_netfddott_netfd.__type__godot_internaldotnetdotNet_t_netfddotT_netFD), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_netfddott_netfd.__type__godot_internaldotnetdotNet_t_netfddotT_netFD }))));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/rawconn.go#L58"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("raw-write" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/rawconn.go#L61"
        return _err;
    }
    @:keep
    @:tdfield
    static public function read( _c:go.Ref<go._internal.net.Net_t_rawconn.T_rawConn>, _f:go.GoUIntptr -> Bool):go.Error {
        @:recv var _c:go.Ref<go._internal.net.Net_t_rawconn.T_rawConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/rawconn.go#L41"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/rawconn.go#L42"
            return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
        };
        var _err = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._pfd.rawRead(_f) : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/rawconn.go#L45"
        go._internal.runtime.Runtime_keepalive.keepAlive(new go.AnyInterface(go.Go.asInterface((@:checkr _c ?? throw "null pointer dereference")._fd, _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_netfddott_netfd.__type__godot_internaldotnetdotNet_t_netfddotT_netFD), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_netfddott_netfd.__type__godot_internaldotnetdotNet_t_netfddotT_netFD }))));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/rawconn.go#L46"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("raw-read" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr, addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._raddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/rawconn.go#L49"
        return _err;
    }
    @:keep
    @:tdfield
    static public function control( _c:go.Ref<go._internal.net.Net_t_rawconn.T_rawConn>, _f:go.GoUIntptr -> Void):go.Error {
        @:recv var _c:go.Ref<go._internal.net.Net_t_rawconn.T_rawConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/rawconn.go#L29"
        if (!_c._ok()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/rawconn.go#L30"
            return go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno);
        };
        var _err = ((@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._pfd.rawControl(_f) : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/rawconn.go#L33"
        go._internal.runtime.Runtime_keepalive.keepAlive(new go.AnyInterface(go.Go.asInterface((@:checkr _c ?? throw "null pointer dereference")._fd, _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_netfddott_netfd.__type__godot_internaldotnetdotNet_t_netfddotT_netFD), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_netfddott_netfd.__type__godot_internaldotnetdotNet_t_netfddotT_netFD }))));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/rawconn.go#L34"
        if (_err != null) {
            _err = go.Go.asInterface((go.Go.setRef(({ op : ("raw-control" : go.GoString), net : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._net?.__copy__(), source : (null : go._internal.net.Net_addr.Addr), addr : (@:checkr (@:checkr _c ?? throw "null pointer dereference")._fd ?? throw "null pointer dereference")._laddr, err : _err } : go._internal.net.Net_operror.OpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError })) : go.Ref<go._internal.net.Net_operror.OpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_operrordotoperror.__type__godot_internaldotnetdotNet_operrordotOpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/rawconn.go#L37"
        return _err;
    }
    @:keep
    @:tdfield
    static public function _ok( _c:go.Ref<go._internal.net.Net_t_rawconn.T_rawConn>):Bool {
        @:recv var _c:go.Ref<go._internal.net.Net_t_rawconn.T_rawConn> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/rawconn.go#L26"
        return (({
            final value = _c;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && ({
            final value = (@:checkr _c ?? throw "null pointer dereference")._fd;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) : Bool);
    }
}
