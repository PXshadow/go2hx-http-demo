package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _cutspace(_s:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L938"
        while ((((_s.length) > (0 : go.GoInt) : Bool) && (_s[(0 : go.GoInt)] == (32 : go.GoUInt8)) : Bool)) {
            _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L941"
        return _s?.__copy__();
    }
