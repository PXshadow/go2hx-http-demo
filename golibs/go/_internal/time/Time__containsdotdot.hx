package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _containsDotDot(_s:go.GoString):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L699"
        if (((_s.length) < (2 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L700"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L702"
        {
            var _i = (0 : go.GoInt);
            while ((_i < ((_s.length) - (1 : go.GoInt) : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L703"
                if (((_s[(_i : go.GoInt)] == (46 : go.GoUInt8)) && (_s[(_i + (1 : go.GoInt) : go.GoInt)] == (46 : go.GoUInt8)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L704"
                    return true;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L707"
        return false;
    }
