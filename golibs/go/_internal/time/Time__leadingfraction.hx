package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
function _leadingFraction(_s:go.GoString):{ var _0 : go.GoUInt64; var _1 : go.GoFloat64; var _2 : go.GoString; } {
        var _x = (0 : go.GoUInt64), _scale = (0 : go.GoFloat64), _rem = ("" : go.GoString);
        var _i = (0 : go.GoInt);
        _scale = (1 : go.GoFloat64);
        var _overflow = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1549"
        while ((_i < (_s.length) : Bool)) {
            var _c = (_s[(_i : go.GoInt)] : go.GoUInt8);
//"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1551"
            if (((_c < (48 : go.GoUInt8) : Bool) || (_c > (57 : go.GoUInt8) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1552"
                break;
            };
//"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1554"
            if (_overflow) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1555"
                {
                    _i++;
                    continue;
                };
            };
//"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1557"
            if ((_x > (922337203685477580i64 : go.GoUInt64) : Bool)) {
                _overflow = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1560"
                {
                    _i++;
                    continue;
                };
            };
var _y = (((_x * (10i64 : go.GoUInt64) : go.GoUInt64) + (_c : go.GoUInt64) : go.GoUInt64) - (48i64 : go.GoUInt64) : go.GoUInt64);
//"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1563"
            if ((_y > (-9223372036854775808i64 : go.GoUInt64) : Bool)) {
                _overflow = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1565"
                {
                    _i++;
                    continue;
                };
            };
_x = _y;
_scale = (_scale * ((10 : go.GoFloat64)) : go.GoFloat64);
            _i++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/format.go#L1570"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : go.GoFloat64; var _2 : go.GoString; } = { _0 : _x, _1 : _scale, _2 : (_s.__slice__(_i) : go.GoString)?.__copy__() };
            _x = __tmp__._0;
            _scale = __tmp__._1;
            _rem = __tmp__._2;
            __tmp__;
        };
    }
