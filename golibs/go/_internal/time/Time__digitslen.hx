package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _digitsLen(_std:go.GoInt):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L481"
        return (((_std >> (16i64 : go.GoUInt64) : go.GoInt)) & (4095 : go.GoInt) : go.GoInt);
    }
