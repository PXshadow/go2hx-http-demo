package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _closefd(_fd:go.GoUIntptr):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/sys_unix.go#L40"
        go._internal.syscall.Syscall_close.close((_fd : go.GoInt));
    }
