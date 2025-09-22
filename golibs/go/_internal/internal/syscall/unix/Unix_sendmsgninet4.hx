package go._internal.internal.syscall.unix;
function sendmsgNInet4(_fd:go.GoInt, _p:go.Slice<go.GoUInt8>, _oob:go.Slice<go.GoUInt8>, _to:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>, _flags:go.GoInt):{ var _0 : go.GoInt; var _1 : go.Error; } {
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/syscall/unix/net_js.go#L31"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((new go.GoUIntptr(38) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
