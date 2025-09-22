package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _getnum(_s:go.GoString, _fixed:Bool):{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L911"
        if (!(go._internal.time.Time__isdigit._isDigit(_s?.__copy__(), (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L912"
            return { _0 : (0 : go.GoInt), _1 : _s?.__copy__(), _2 : go._internal.time.Time__errbad._errBad };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L914"
        if (!(go._internal.time.Time__isdigit._isDigit(_s?.__copy__(), (1 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L915"
            if (_fixed) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L916"
                return { _0 : (0 : go.GoInt), _1 : _s?.__copy__(), _2 : go._internal.time.Time__errbad._errBad };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L918"
            return { _0 : ((_s[(0 : go.GoInt)] - (48 : go.GoUInt8) : go.GoUInt8) : go.GoInt), _1 : (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__(), _2 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L920"
        return { _0 : ((((_s[(0 : go.GoInt)] - (48 : go.GoUInt8) : go.GoUInt8) : go.GoInt) * (10 : go.GoInt) : go.GoInt) + ((_s[(1 : go.GoInt)] - (48 : go.GoUInt8) : go.GoUInt8) : go.GoInt) : go.GoInt), _1 : (_s.__slice__((2 : go.GoInt)) : go.GoString)?.__copy__(), _2 : (null : go.Error) };
    }
