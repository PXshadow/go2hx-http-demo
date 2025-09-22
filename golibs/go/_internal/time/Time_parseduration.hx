package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function parseDuration(_s:go.GoString):{ var _0 : go._internal.time.Time_duration.Duration; var _1 : go.Error; } {
        var _orig = (_s?.__copy__() : go.GoString);
        var _d:go.GoUInt64 = (0 : go.GoUInt64);
        var _neg = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1596"
        if (_s != ((go.Go.str() : go.GoString))) {
            var _c = (_s[(0 : go.GoInt)] : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1598"
            if (((_c == (45 : go.GoUInt8)) || (_c == (43 : go.GoUInt8)) : Bool)) {
                _neg = _c == ((45 : go.GoUInt8));
                _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1604"
        if (_s == (("0" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1605"
            return { _0 : (0i64 : go._internal.time.Time_duration.Duration), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1607"
        if (_s == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1608"
            return { _0 : (0i64 : go._internal.time.Time_duration.Duration), _1 : go._internal.errors.Errors_new_.new_((("time: invalid duration " : go.GoString) + go._internal.time.Time__quote._quote(_orig?.__copy__())?.__copy__() : go.GoString)?.__copy__()) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1610"
        while (_s != ((go.Go.str() : go.GoString))) {
            var _v:go.GoUInt64 = (0 : go.GoUInt64), _f:go.GoUInt64 = (0 : go.GoUInt64), _scale:go.GoFloat64 = (1 : go.GoFloat64);
            var _err:go.Error = (null : go.Error);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1619"
            if (!(((_s[(0 : go.GoInt)] == (46 : go.GoUInt8)) || (((48 : go.GoUInt8) <= _s[(0 : go.GoInt)] : Bool) && (_s[(0 : go.GoInt)] <= (57 : go.GoUInt8) : Bool) : Bool) : Bool))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1620"
                return { _0 : (0i64 : go._internal.time.Time_duration.Duration), _1 : go._internal.errors.Errors_new_.new_((("time: invalid duration " : go.GoString) + go._internal.time.Time__quote._quote(_orig?.__copy__())?.__copy__() : go.GoString)?.__copy__()) };
            };
            var _pl = (_s.length : go.GoInt);
            {
                var __tmp__ = (go._internal.time.Time__leadingint._leadingInt(_s?.__copy__()) : { var _0 : go.GoUInt64; var _1 : go.GoString; var _2 : go.Error; });
                _v = @:tmpset0 __tmp__._0;
                _s = @:tmpset0 __tmp__._1?.__copy__();
                _err = @:tmpset0 __tmp__._2;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1625"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1626"
                return { _0 : (0i64 : go._internal.time.Time_duration.Duration), _1 : go._internal.errors.Errors_new_.new_((("time: invalid duration " : go.GoString) + go._internal.time.Time__quote._quote(_orig?.__copy__())?.__copy__() : go.GoString)?.__copy__()) };
            };
            var _pre = (_pl != ((_s.length)) : Bool);
            var _post = (false : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1632"
            if (((_s != (go.Go.str() : go.GoString)) && (_s[(0 : go.GoInt)] == (46 : go.GoUInt8)) : Bool)) {
                _s = (_s.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                var _pl = (_s.length : go.GoInt);
                {
                    var __tmp__ = go._internal.time.Time__leadingfraction._leadingFraction(_s?.__copy__());
                    _f = @:tmpset0 __tmp__._0;
                    _scale = @:tmpset0 __tmp__._1;
                    _s = @:tmpset0 __tmp__._2?.__copy__();
                };
                _post = _pl != ((_s.length));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1638"
            if ((!_pre && !_post : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1640"
                return { _0 : (0i64 : go._internal.time.Time_duration.Duration), _1 : go._internal.errors.Errors_new_.new_((("time: invalid duration " : go.GoString) + go._internal.time.Time__quote._quote(_orig?.__copy__())?.__copy__() : go.GoString)?.__copy__()) };
            };
            var _i = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1645"
            while ((_i < (_s.length) : Bool)) {
                var _c = (_s[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1647"
                if (((_c == (46 : go.GoUInt8)) || (((48 : go.GoUInt8) <= _c : Bool) && (_c <= (57 : go.GoUInt8) : Bool) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1648"
                    break;
                };
                _i++;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1651"
            if (_i == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1652"
                return { _0 : (0i64 : go._internal.time.Time_duration.Duration), _1 : go._internal.errors.Errors_new_.new_((("time: missing unit in duration " : go.GoString) + go._internal.time.Time__quote._quote(_orig?.__copy__())?.__copy__() : go.GoString)?.__copy__()) };
            };
            var _u = ((_s.__slice__(0, _i) : go.GoString)?.__copy__() : go.GoString);
            _s = (_s.__slice__(_i) : go.GoString)?.__copy__();
            var __tmp__ = (go._internal.time.Time__unitmap._unitMap != null && go._internal.time.Time__unitmap._unitMap.__exists__(_u?.__copy__()) ? { _0 : go._internal.time.Time__unitmap._unitMap[_u?.__copy__()], _1 : true } : { _0 : (0 : go.GoUInt64), _1 : false }), _unit:go.GoUInt64 = __tmp__._0, _ok:Bool = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1657"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1658"
                return { _0 : (0i64 : go._internal.time.Time_duration.Duration), _1 : go._internal.errors.Errors_new_.new_((((("time: unknown unit " : go.GoString) + go._internal.time.Time__quote._quote(_u?.__copy__())?.__copy__() : go.GoString) + (" in duration " : go.GoString)?.__copy__() : go.GoString) + go._internal.time.Time__quote._quote(_orig?.__copy__())?.__copy__() : go.GoString)?.__copy__()) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1660"
            if ((_v > ((-9223372036854775808i64 : go.GoUInt64) / _unit : go.GoUInt64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1662"
                return { _0 : (0i64 : go._internal.time.Time_duration.Duration), _1 : go._internal.errors.Errors_new_.new_((("time: invalid duration " : go.GoString) + go._internal.time.Time__quote._quote(_orig?.__copy__())?.__copy__() : go.GoString)?.__copy__()) };
            };
            _v = (_v * (_unit) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1665"
            if ((_f > (0i64 : go.GoUInt64) : Bool)) {
                _v = (_v + ((((_f : go.GoFloat64) * (((_unit : go.GoFloat64) / _scale : go.GoFloat64)) : go.GoFloat64) : go.GoUInt64)) : go.GoUInt64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1669"
                if ((_v > (-9223372036854775808i64 : go.GoUInt64) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1671"
                    return { _0 : (0i64 : go._internal.time.Time_duration.Duration), _1 : go._internal.errors.Errors_new_.new_((("time: invalid duration " : go.GoString) + go._internal.time.Time__quote._quote(_orig?.__copy__())?.__copy__() : go.GoString)?.__copy__()) };
                };
            };
            _d = (_d + (_v) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1675"
            if ((_d > (-9223372036854775808i64 : go.GoUInt64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1676"
                return { _0 : (0i64 : go._internal.time.Time_duration.Duration), _1 : go._internal.errors.Errors_new_.new_((("time: invalid duration " : go.GoString) + go._internal.time.Time__quote._quote(_orig?.__copy__())?.__copy__() : go.GoString)?.__copy__()) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1679"
        if (_neg) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1680"
            return { _0 : -(_d : go._internal.time.Time_duration.Duration), _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1682"
        if ((_d > (9223372036854775807i64 : go.GoUInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1683"
            return { _0 : (0i64 : go._internal.time.Time_duration.Duration), _1 : go._internal.errors.Errors_new_.new_((("time: invalid duration " : go.GoString) + go._internal.time.Time__quote._quote(_orig?.__copy__())?.__copy__() : go.GoString)?.__copy__()) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1685"
        return { _0 : (_d : go._internal.time.Time_duration.Duration), _1 : (null : go.Error) };
    }
