package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _loadTzinfoFromDirOrZip(_dir:go.GoString, _name:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L366"
        if ((((_dir.length) > (4 : go.GoInt) : Bool) && ((_dir.__slice__(((_dir.length) - (4 : go.GoInt) : go.GoInt)) : go.GoString) == (".zip" : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L367"
            return go._internal.time.Time__loadtzinfofromzip._loadTzinfoFromZip(_dir?.__copy__(), _name?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L369"
        if (_dir != ((go.Go.str() : go.GoString))) {
            _name = ((_dir + ("/" : go.GoString)?.__copy__() : go.GoString) + _name?.__copy__() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo_read.go#L372"
        return go._internal.time.Time__readfile._readFile(_name?.__copy__());
    }
