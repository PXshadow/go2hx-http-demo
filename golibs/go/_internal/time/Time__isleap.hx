package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _isLeap(_year:go.GoInt):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L1428"
        return (((_year % (4 : go.GoInt) : go.GoInt) == (0 : go.GoInt)) && ((((_year % (100 : go.GoInt) : go.GoInt) != (0 : go.GoInt)) || ((_year % (400 : go.GoInt) : go.GoInt) == (0 : go.GoInt)) : Bool)) : Bool);
    }
