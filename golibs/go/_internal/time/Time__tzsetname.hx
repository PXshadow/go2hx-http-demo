package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _tzsetName(_s:go.GoString):{ var _0 : go.GoString; var _1 : go.GoString; var _2 : Bool; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L368"
        if ((_s.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L369"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L371"
        if (_s[(0 : go.GoInt)] != ((60 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L372"
            if (_s != null) for (_i => _r in _s) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L373"
                {
                    final __value__ = _r;
                    if (__value__ == ((48 : go.GoInt32)) || __value__ == ((49 : go.GoInt32)) || __value__ == ((50 : go.GoInt32)) || __value__ == ((51 : go.GoInt32)) || __value__ == ((52 : go.GoInt32)) || __value__ == ((53 : go.GoInt32)) || __value__ == ((54 : go.GoInt32)) || __value__ == ((55 : go.GoInt32)) || __value__ == ((56 : go.GoInt32)) || __value__ == ((57 : go.GoInt32)) || __value__ == ((44 : go.GoInt32)) || __value__ == ((45 : go.GoInt32)) || __value__ == ((43 : go.GoInt32))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L375"
                        if ((_i < (3 : go.GoInt) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L376"
                            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L378"
                        return { _0 : (_s.__slice__(0, _i) : go.GoString)?.__copy__(), _1 : (_s.__slice__(_i) : go.GoString)?.__copy__(), _2 : true };
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L381"
            if (((_s.length) < (3 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L382"
                return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L384"
            return { _0 : _s?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : true };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L386"
            if (_s != null) for (_i => _r in _s) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L387"
                if (_r == ((62 : go.GoInt32))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L388"
                    return { _0 : (_s.__slice__((1 : go.GoInt), _i) : go.GoString)?.__copy__(), _1 : (_s.__slice__((_i + (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__(), _2 : true };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L391"
            return { _0 : (go.Go.str() : go.GoString)?.__copy__(), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
        };
    }
