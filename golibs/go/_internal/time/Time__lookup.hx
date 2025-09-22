package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _lookup(_tab:go.Slice<go.GoString>, _val:go.GoString):{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L388"
        if (_tab != null) for (_i => _v in _tab) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L389"
            if ((((_val.length) >= (_v.length) : Bool) && go._internal.time.Time__match._match((_val.__slice__((0 : go.GoInt), (_v.length)) : go.GoString)?.__copy__(), _v?.__copy__()) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L390"
                return { _0 : _i, _1 : (_val.__slice__((_v.length)) : go.GoString)?.__copy__(), _2 : (null : go.Error) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L393"
        return { _0 : (-1 : go.GoInt), _1 : _val?.__copy__(), _2 : go._internal.time.Time__errbad._errBad };
    }
