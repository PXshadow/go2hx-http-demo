package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _interrupt():Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/sys_unix.go#L22"
        if (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/sys_unix.go#L23"
            go._internal.syscall.Syscall_kill.kill(go._internal.syscall.Syscall_getpid.getpid(), (1 : go._internal.syscall.Syscall_signal.Signal));
        };
    }
