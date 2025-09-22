package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _skip(_value:go.GoString, _prefix:go.GoString):{ var _0 : go.GoString; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L947"
        while (((_prefix.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L948"
            if (_prefix[(0 : go.GoInt)] == ((32 : go.GoUInt8))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L949"
                if ((((_value.length) > (0 : go.GoInt) : Bool) && (_value[(0 : go.GoInt)] != (32 : go.GoUInt8)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L950"
                    return { _0 : _value?.__copy__(), _1 : go._internal.time.Time__errbad._errBad };
                };
                _prefix = go._internal.time.Time__cutspace._cutspace(_prefix?.__copy__())?.__copy__();
                _value = go._internal.time.Time__cutspace._cutspace(_value?.__copy__())?.__copy__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L954"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L956"
            if (((_value.length == (0 : go.GoInt)) || (_value[(0 : go.GoInt)] != _prefix[(0 : go.GoInt)]) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L957"
                return { _0 : _value?.__copy__(), _1 : go._internal.time.Time__errbad._errBad };
            };
            _prefix = (_prefix.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
            _value = (_value.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L962"
        return { _0 : _value?.__copy__(), _1 : (null : go.Error) };
    }
