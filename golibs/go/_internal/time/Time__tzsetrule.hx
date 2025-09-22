package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _tzsetRule(_s:go.GoString):{ var _0 : go._internal.time.Time_t_rule.T_rule; var _1 : go.GoString; var _2 : Bool; } {
        var _r:go._internal.time.Time_t_rule.T_rule = ({} : go._internal.time.Time_t_rule.T_rule);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L473"
        if ((_s.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L474"
            return { _0 : (new go._internal.time.Time_t_rule.T_rule() : go._internal.time.Time_t_rule.T_rule), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
        };
        var _ok = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L477"
        if (_s[(0 : go.GoInt)] == ((74 : go.GoUInt8))) {
            var _jday:go.GoInt = (0 : go.GoInt);
            {
                var __tmp__ = go._internal.time.Time__tzsetnum._tzsetNum((_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__(), (1 : go.GoInt), (365 : go.GoInt));
                _jday = @:tmpset0 __tmp__._0;
                _s = @:tmpset0 __tmp__._1?.__copy__();
                _ok = @:tmpset0 __tmp__._2;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L480"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L481"
                return { _0 : (new go._internal.time.Time_t_rule.T_rule() : go._internal.time.Time_t_rule.T_rule), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
            };
            _r._kind = (0 : go._internal.time.Time_t_rulekind.T_ruleKind);
            _r._day = _jday;
        } else if (_s[(0 : go.GoInt)] == ((77 : go.GoUInt8))) {
            var _mon:go.GoInt = (0 : go.GoInt);
            {
                var __tmp__ = go._internal.time.Time__tzsetnum._tzsetNum((_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__(), (1 : go.GoInt), (12 : go.GoInt));
                _mon = @:tmpset0 __tmp__._0;
                _s = @:tmpset0 __tmp__._1?.__copy__();
                _ok = @:tmpset0 __tmp__._2;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L488"
            if (((!_ok || (_s.length) == ((0 : go.GoInt)) : Bool) || (_s[(0 : go.GoInt)] != (46 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L489"
                return { _0 : (new go._internal.time.Time_t_rule.T_rule() : go._internal.time.Time_t_rule.T_rule), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
            };
            var _week:go.GoInt = (0 : go.GoInt);
            {
                var __tmp__ = go._internal.time.Time__tzsetnum._tzsetNum((_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__(), (1 : go.GoInt), (5 : go.GoInt));
                _week = @:tmpset0 __tmp__._0;
                _s = @:tmpset0 __tmp__._1?.__copy__();
                _ok = @:tmpset0 __tmp__._2;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L494"
            if (((!_ok || (_s.length) == ((0 : go.GoInt)) : Bool) || (_s[(0 : go.GoInt)] != (46 : go.GoUInt8)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L495"
                return { _0 : (new go._internal.time.Time_t_rule.T_rule() : go._internal.time.Time_t_rule.T_rule), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
            };
            var _day:go.GoInt = (0 : go.GoInt);
            {
                var __tmp__ = go._internal.time.Time__tzsetnum._tzsetNum((_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__(), (0 : go.GoInt), (6 : go.GoInt));
                _day = @:tmpset0 __tmp__._0;
                _s = @:tmpset0 __tmp__._1?.__copy__();
                _ok = @:tmpset0 __tmp__._2;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L499"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L500"
                return { _0 : (new go._internal.time.Time_t_rule.T_rule() : go._internal.time.Time_t_rule.T_rule), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
            };
            _r._kind = (2 : go._internal.time.Time_t_rulekind.T_ruleKind);
            _r._day = _day;
            _r._week = _week;
            _r._mon = _mon;
        } else {
            var _day:go.GoInt = (0 : go.GoInt);
            {
                var __tmp__ = go._internal.time.Time__tzsetnum._tzsetNum(_s?.__copy__(), (0 : go.GoInt), (365 : go.GoInt));
                _day = @:tmpset0 __tmp__._0;
                _s = @:tmpset0 __tmp__._1?.__copy__();
                _ok = @:tmpset0 __tmp__._2;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L509"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L510"
                return { _0 : (new go._internal.time.Time_t_rule.T_rule() : go._internal.time.Time_t_rule.T_rule), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
            };
            _r._kind = (1 : go._internal.time.Time_t_rulekind.T_ruleKind);
            _r._day = _day;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L516"
        if (((_s.length == (0 : go.GoInt)) || (_s[(0 : go.GoInt)] != (47 : go.GoUInt8)) : Bool)) {
            _r._time = (7200 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L518"
            return { _0 : _r?.__copy__(), _1 : _s?.__copy__(), _2 : true };
        };
        var __tmp__ = go._internal.time.Time__tzsetoffset._tzsetOffset((_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__()), _offset:go.GoInt = __tmp__._0, _s:go.GoString = __tmp__._1, _ok:Bool = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L522"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L523"
            return { _0 : (new go._internal.time.Time_t_rule.T_rule() : go._internal.time.Time_t_rule.T_rule), _1 : (go.Go.str() : go.GoString)?.__copy__(), _2 : false };
        };
        _r._time = _offset;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/zoneinfo.go#L527"
        return { _0 : _r?.__copy__(), _1 : _s?.__copy__(), _2 : true };
    }
