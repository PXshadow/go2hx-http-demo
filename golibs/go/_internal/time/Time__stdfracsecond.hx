package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _stdFracSecond(_code:go.GoInt, _n:go.GoInt, _c:go.GoInt):go.GoInt {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L474"
        if (_c == ((46 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L475"
            return (_code | ((((_n & (4095 : go.GoInt) : go.GoInt)) << (16i64 : go.GoUInt64) : go.GoInt)) : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L477"
        return ((_code | ((((_n & (4095 : go.GoInt) : go.GoInt)) << (16i64 : go.GoUInt64) : go.GoInt)) : go.GoInt) | (268435456 : go.GoInt) : go.GoInt);
    }
