package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _open(_name:go.GoString):{ var _0 : go.GoUIntptr; var _1 : go.Error; } {
        var __tmp__ = go._internal.syscall.Syscall_open.open(_name?.__copy__(), (0 : go.GoInt), (0u32 : go.GoUInt32)), _fd:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/sys_unix.go#L29"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/sys_unix.go#L30"
            return { _0 : (new go.GoUIntptr(0) : go.GoUIntptr), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/sys_unix.go#L32"
        return { _0 : (new go.GoUIntptr(_fd) : go.GoUIntptr), _1 : (null : go.Error) };
    }
