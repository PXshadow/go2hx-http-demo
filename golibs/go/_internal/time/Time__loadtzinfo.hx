package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _loadTzinfo(_name:go.GoString, _source:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L519"
        if ((((_source.length) >= (6 : go.GoInt) : Bool) && ((_source.__slice__(((_source.length) - (6 : go.GoInt) : go.GoInt)) : go.GoString) == ("tzdata" : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L520"
            return go._internal.time.Time__loadtzinfofromtzdata._loadTzinfoFromTzdata(_source?.__copy__(), _name?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L522"
        return go._internal.time.Time__loadtzinfofromdirorzip._loadTzinfoFromDirOrZip(_source?.__copy__(), _name?.__copy__());
    }
