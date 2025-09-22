package go._internal.internal.syscall.unix;
function recvmsgInet4(_fd:go.GoInt, _p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _flags:go.GoInt, _from:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } {
        var _n = (0 : go.GoInt), _oobn = (0 : go.GoInt), _recvflags = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/syscall/unix/net_js.go#L39"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (0 : go.GoInt), _2 : (0 : go.GoInt), _3 : go.Go.asInterface((new go.GoUIntptr(38) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _n = __tmp__._0;
            _oobn = __tmp__._1;
            _recvflags = __tmp__._2;
            _err = __tmp__._3;
            __tmp__;
        };
    }
