package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _commaOrPeriod(_b:go.GoUInt8):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1491"
        return ((_b == (46 : go.GoUInt8)) || (_b == (44 : go.GoUInt8)) : Bool);
    }
