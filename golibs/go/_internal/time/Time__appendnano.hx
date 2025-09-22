package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _appendNano(_b:go.Slice<go.GoUInt8>, _nanosec:go.GoInt, _std:go.GoInt):go.Slice<go.GoUInt8> {
        var _trim = ((_std & (65535 : go.GoInt) : go.GoInt) == ((35 : go.GoInt)) : Bool);
        var _n = (go._internal.time.Time__digitslen._digitsLen(_std) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L496"
        if ((_trim && (((_n == (0 : go.GoInt)) || (_nanosec == (0 : go.GoInt)) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L497"
            return _b;
        };
        var _dot = (go._internal.time.Time__separator._separator(_std) : go.GoUInt8);
        _b = (_b.__append__(_dot) : go.Slice<go.GoUInt8>);
        _b = go._internal.time.Time__appendint._appendInt(_b, _nanosec, (9 : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L502"
        if ((_n < (9 : go.GoInt) : Bool)) {
            _b = (_b.__slice__(0, (((_b.length) - (9 : go.GoInt) : go.GoInt) + _n : go.GoInt)) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L505"
        if (_trim) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L506"
            while ((((_b.length) > (0 : go.GoInt) : Bool) && (_b[((_b.length) - (1 : go.GoInt) : go.GoInt)] == (48 : go.GoUInt8)) : Bool)) {
                _b = (_b.__slice__(0, ((_b.length) - (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L509"
            if ((((_b.length) > (0 : go.GoInt) : Bool) && (_b[((_b.length) - (1 : go.GoInt) : go.GoInt)] == _dot) : Bool)) {
                _b = (_b.__slice__(0, ((_b.length) - (1 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt8>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L513"
        return _b;
    }
