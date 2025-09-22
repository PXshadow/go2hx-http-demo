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
@:keep @:allow(go._internal.net.Net.T_fakeNetFD_asInterface) class T_fakeNetFD_static_extension {
    @:keep
    @:tdfield
    static public function _dup( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>):{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        var _f = (null : go.Ref<go._internal.os.Os_file.File>), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L405"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.os.Os_file.File>; var _1 : go.Error; } = { _0 : null, _1 : go.Go.asInterface((new go.GoUIntptr(38) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _f = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _writeMsg( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>, _p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _sa:go._internal.syscall.Syscall_sockaddr.Sockaddr):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        var _n = (0 : go.GoInt), _oobn = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L401"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : go.Go.asInterface((new go.GoUIntptr(38) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _n = __tmp__._0;
            _oobn = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _writeToInet6( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>, _p:go.Slice<go.GoUInt8>, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L397"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((new go.GoUIntptr(38) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _writeToInet4( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>, _p:go.Slice<go.GoUInt8>, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L393"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((new go.GoUIntptr(38) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _writeTo( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>, _p:go.Slice<go.GoUInt8>, _sa:go._internal.syscall.Syscall_sockaddr.Sockaddr):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L389"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((new go.GoUIntptr(38) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _writeMsgInet6( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>, _p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        var _n = (0 : go.GoInt), _oobn = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L385"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : go.Go.asInterface((new go.GoUIntptr(38) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _n = __tmp__._0;
            _oobn = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _writeMsgInet4( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>, _p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        var _n = (0 : go.GoInt), _oobn = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L381"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : go.Go.asInterface((new go.GoUIntptr(38) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _n = __tmp__._0;
            _oobn = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _readMsgInet6( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>, _p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _flags:go.GoInt, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        var _n = (0 : go.GoInt), _oobn = (0 : go.GoInt), _retflags = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L377"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : (0 : go.GoInt), _3 : go.Go.asInterface((new go.GoUIntptr(38) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _n = __tmp__._0;
            _oobn = __tmp__._1;
            _retflags = __tmp__._2;
            _err = __tmp__._3;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _readMsgInet4( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>, _p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _flags:go.GoInt, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        var _n = (0 : go.GoInt), _oobn = (0 : go.GoInt), _retflags = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L373"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : (0 : go.GoInt), _3 : go.Go.asInterface((new go.GoUIntptr(38) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _n = __tmp__._0;
            _oobn = __tmp__._1;
            _retflags = __tmp__._2;
            _err = __tmp__._3;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _readMsg( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>, _p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _flags:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _4 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        var _n = (0 : go.GoInt), _oobn = (0 : go.GoInt), _retflags = (0 : go.GoInt), _sa = (null : go._internal.syscall.Syscall_sockaddr.Sockaddr), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L369"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _4 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : (0 : go.GoInt), _3 : (null : go._internal.syscall.Syscall_sockaddr.Sockaddr), _4 : go.Go.asInterface((new go.GoUIntptr(38) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _n = __tmp__._0;
            _oobn = __tmp__._1;
            _retflags = __tmp__._2;
            _sa = __tmp__._3;
            _err = __tmp__._4;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _readFromInet6( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>, _p:go.Slice<go.GoUInt8>, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet6.SockaddrInet6>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L365"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((new go.GoUIntptr(38) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _readFromInet4( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>, _p:go.Slice<go.GoUInt8>, _sa:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L361"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((new go.GoUIntptr(38) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _readFrom( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _2 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        var _n = (0 : go.GoInt), _sa = (null : go._internal.syscall.Syscall_sockaddr.Sockaddr), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L357"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _2 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (null : go._internal.syscall.Syscall_sockaddr.Sockaddr), _2 : go.Go.asInterface((new go.GoUIntptr(38) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _n = __tmp__._0;
            _sa = __tmp__._1;
            _err = __tmp__._2;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _connect( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>, _ctx:go._internal.context.Context_context.Context, _la:go._internal.syscall.Syscall_sockaddr.Sockaddr, _ra:go._internal.syscall.Syscall_sockaddr.Sockaddr):{ var _0 : go._internal.syscall.Syscall_sockaddr.Sockaddr; var _1 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L353"
        return { _0 : (null : go._internal.syscall.Syscall_sockaddr.Sockaddr), _1 : go.Go.asInterface((new go.GoUIntptr(38) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
    }
    @:keep
    @:tdfield
    static public function setWriteDeadline( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>, _t:go._internal.time.Time_time.Time):go.Error {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L248"
        (@:checkr _fd ?? throw "null pointer dereference")._w.setWriteDeadline(_t?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L249"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function setReadDeadline( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>, _t:go._internal.time.Time_time.Time):go.Error {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L243"
        (@:checkr _fd ?? throw "null pointer dereference")._r.setReadDeadline(_t?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L244"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function setDeadline( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>, _t:go._internal.time.Time_time.Time):go.Error {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L237"
        (@:checkr _fd ?? throw "null pointer dereference")._r.setReadDeadline(_t?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L238"
        (@:checkr _fd ?? throw "null pointer dereference")._w.setWriteDeadline(_t?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L239"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _accept( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>):{ var _0 : go.Ref<go._internal.net.Net_t_netfd.T_netFD>; var _1 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        var __tmp__ = (@:checkr _fd ?? throw "null pointer dereference")._incoming.__smartGet__(), _c = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L230"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L231"
            return { _0 : null, _1 : go.Go.asInterface((new go.GoUIntptr(22) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L233"
        return { _0 : _c, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _closeWrite( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>):go.Error {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L224"
        (@:checkr _fd ?? throw "null pointer dereference")._w.close();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L225"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _closeRead( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>):go.Error {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L219"
        (@:checkr _fd ?? throw "null pointer dereference")._r.close();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L220"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function close( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>):go.Error {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L196"
        (@:checkr _fd ?? throw "null pointer dereference")._closedMu.lock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L197"
        if ((@:checkr _fd ?? throw "null pointer dereference")._closed) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L198"
            (@:checkr _fd ?? throw "null pointer dereference")._closedMu.unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L199"
            return (null : go.Error);
        };
        (@:checkr _fd ?? throw "null pointer dereference")._closed = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L202"
        (@:checkr _fd ?? throw "null pointer dereference")._closedMu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L204"
        if (new go.AnyInterface((@:checkr _fd ?? throw "null pointer dereference")._listener, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_fakenetaddrdott_fakenetaddr.__type__godot_internaldotnetdotNet_t_fakenetaddrdotT_fakeNetAddr)) != new go.AnyInterface(((new go._internal.net.Net_t_fakenetaddr.T_fakeNetAddr() : go._internal.net.Net_t_fakenetaddr.T_fakeNetAddr)), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_t_fakenetaddrdott_fakenetaddr.__type__godot_internaldotnetdotNet_t_fakenetaddrdotT_fakeNetAddr))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L205"
            go._internal.net.Net__listenersmu._listenersMu.lock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L206"
            if (go._internal.net.Net__listeners._listeners != null) go._internal.net.Net__listeners._listeners.__remove__((@:checkr _fd ?? throw "null pointer dereference")._listener);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L207"
            if ((@:checkr _fd ?? throw "null pointer dereference")._incoming != null) (@:checkr _fd ?? throw "null pointer dereference")._incoming.__close__();
            (@:checkr _fd ?? throw "null pointer dereference")._listener = (new go._internal.net.Net_t_fakenetaddr.T_fakeNetAddr() : go._internal.net.Net_t_fakenetaddr.T_fakeNetAddr);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L209"
            go._internal.net.Net__listenersmu._listenersMu.unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L210"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L213"
        (@:checkr _fd ?? throw "null pointer dereference")._r.close();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L214"
        (@:checkr _fd ?? throw "null pointer dereference")._w.close();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L215"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function write( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        var _nn = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L192"
        return (@:checkr _fd ?? throw "null pointer dereference")._w.write(_p);
    }
    @:keep
    @:tdfield
    static public function read( _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _fd:go.Ref<go._internal.net.Net_t_fakenetfd.T_fakeNetFD> = _fd;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/net_fake.go#L188"
        return (@:checkr _fd ?? throw "null pointer dereference")._r.read(_p);
    }
}
