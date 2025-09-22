package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _gorootZoneSource(_goroot:go.GoString):{ var _0 : go.GoString; var _1 : Bool; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_goroot.go#L10"
        if (_goroot == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_goroot.go#L11"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : false };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_goroot.go#L13"
        return { _0 : (_goroot + ("/lib/time/zoneinfo.zip" : go.GoString)?.__copy__() : go.GoString)?.__copy__(), _1 : true };
    }
