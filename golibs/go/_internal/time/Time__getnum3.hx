package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _getnum3(_s:go.GoString, _fixed:Bool):{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; } {
        var _n:go.GoInt = (0 : go.GoInt), _i:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L928"
        {
            _i = (0 : go.GoInt);
            while (((_i < (3 : go.GoInt) : Bool) && (go._internal.time.Time__isdigit._isDigit(_s?.__copy__(), _i) : Bool) : Bool)) {
                _n = ((_n * (10 : go.GoInt) : go.GoInt) + ((_s[(_i : go.GoInt)] - (48 : go.GoUInt8) : go.GoUInt8) : go.GoInt) : go.GoInt);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L931"
        if (((_i == (0 : go.GoInt)) || (_fixed && _i != ((3 : go.GoInt)) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L932"
            return { _0 : (0 : go.GoInt), _1 : _s?.__copy__(), _2 : go._internal.time.Time__errbad._errBad };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L934"
        return { _0 : _n, _1 : (_s.__slice__(_i) : go.GoString)?.__copy__(), _2 : (null : go.Error) };
    }
