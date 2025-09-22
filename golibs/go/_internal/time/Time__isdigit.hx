package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
private function _isDigit__tp__0(_s:go.Slice<go.GoUInt8>, _i:go.GoInt):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L900"
        if (((_s.length) <= _i : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L901"
            return false;
        };
        var _c = (_s[(_i : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L904"
        return (((48 : go.GoUInt8) <= _c : Bool) && (_c <= (57 : go.GoUInt8) : Bool) : Bool);
    }
overload inline extern function _isDigit(_s:go.Slice<go.GoUInt8>, _i:go.GoInt):Bool return _isDigit__tp__0(_s, _i);
private function _isDigit__tp__1(_s:go.GoString, _i:go.GoInt):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L900"
        if (((_s.length) <= _i : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L901"
            return false;
        };
        var _c = (_s[(_i : go.GoInt)] : go.GoUInt8);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L904"
        return (((48 : go.GoUInt8) <= _c : Bool) && (_c <= (57 : go.GoUInt8) : Bool) : Bool);
    }
overload inline extern function _isDigit(_s:go.GoString, _i:go.GoInt):Bool return _isDigit__tp__1(_s, _i);
