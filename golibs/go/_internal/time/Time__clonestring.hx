package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _cloneString(_s:go.GoString):go.GoString {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L838"
        return ((_s : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__();
    }
