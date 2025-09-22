package go._internal.internal.syscall.execenv;
import go._internal.syscall.Syscall;
function default_(_sys:go.Ref<go._internal.syscall.Syscall_sysprocattr.SysProcAttr>):{ var _0 : go.Slice<go.GoString>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/internal/syscall/execenv/execenv_default.go#L18"
        return { _0 : go._internal.syscall.Syscall_environ_.environ_(), _1 : (null : go.Error) };
    }
