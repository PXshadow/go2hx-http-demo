package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _separator(_std:go.GoInt):go.GoUInt8 {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L485"
        if (((_std >> (28i64 : go.GoUInt64) : go.GoInt)) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L486"
            return (46 : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L488"
        return (44 : go.GoUInt8);
    }
