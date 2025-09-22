package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _startsWithLowerCase(_str:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L175"
        if ((_str.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L176"
            return false;
        };
        var _c = (_str[(0 : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L179"
        return (((97 : go.GoUInt8) <= _c : Bool) && (_c <= (122 : go.GoUInt8) : Bool) : Bool);
    }
