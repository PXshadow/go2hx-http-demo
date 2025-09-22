package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function parseInLocation(_layout:go.GoString, _value:go.GoString, _loc:go.Ref<go._internal.time.Time_location.Location>):{ var _0 : go._internal.time.Time_time.Time; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1024"
        if (((_layout == ("2006-01-02T15:04:05Z07:00" : go.GoString)) || (_layout == ("2006-01-02T15:04:05.999999999Z07:00" : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1025"
            {
                var __tmp__ = (go._internal.time.Time__parserfc3339._parseRFC3339(_value?.__copy__(), _loc) : { var _0 : go._internal.time.Time_time.Time; var _1 : Bool; }), _t:go._internal.time.Time_time.Time = __tmp__._0, _ok:Bool = __tmp__._1;
                if (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1026"
                    return { _0 : _t?.__copy__(), _1 : (null : go.Error) };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1029"
        return go._internal.time.Time__parse._parse(_layout?.__copy__(), _value?.__copy__(), _loc, _loc);
    }
