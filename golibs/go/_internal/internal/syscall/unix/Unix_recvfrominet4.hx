package go._internal.internal.syscall.unix;
function recvfromInet4(_fd:go.GoInt, _p:go.Slice<go.GoUInt8>, _flags:go.GoInt, _from:go.Ref<go._internal.syscall.Syscall_sockaddrinet4.SockaddrInet4>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/syscall/unix/net_js.go#L15"
        return { _0 : (0 : go.GoInt), _1 : go.Go.asInterface((new go.GoUIntptr(38) : go._internal.syscall.Syscall_errno.Errno), _internal.gotype.Gotype___type__godot_internaldotsyscalldotsyscall_errnodoterrno.__type__godot_internaldotsyscalldotSyscall_errnodotErrno) };
    }
