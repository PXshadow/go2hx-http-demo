package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _parseGMT(_value:go.GoString):go.GoInt {
        _value = (_value.__slice__((3 : go.GoInt)) : go.GoString)?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1463"
        if ((_value.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1464"
            return (3 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1467"
        return ((3 : go.GoInt) + go._internal.time.Time__parsesignedoffset._parseSignedOffset(_value?.__copy__()) : go.GoInt);
    }
