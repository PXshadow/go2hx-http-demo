package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _read(_fd:go.GoUIntptr, _buf:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/sys_unix.go#L36"
        return go._internal.syscall.Syscall_read.read((_fd : go.GoInt), _buf);
    }
