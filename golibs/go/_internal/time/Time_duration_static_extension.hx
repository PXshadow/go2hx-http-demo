package go._internal.time;
import go._internal.errors.Errors;
import go._internal.syscall.Syscall;
import go._internal.runtime.Runtime;
@:keep @:allow(go._internal.time.Time.Duration_asInterface) class Duration_static_extension {
    @:keep
    @:tdfield
    static public function abs( _d:go._internal.time.Time_duration.Duration):go._internal.time.Time_duration.Duration {
        @:recv var _d:go._internal.time.Time_duration.Duration = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L845"
        if ((_d >= (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L847"
            return _d;
        } else if (_d == ((-9223372036854775808i64 : go._internal.time.Time_duration.Duration))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L849"
            return (9223372036854775807i64 : go._internal.time.Time_duration.Duration);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L851"
            return -_d;
        };
    }
    @:keep
    @:tdfield
    static public function round( _d:go._internal.time.Time_duration.Duration, _m:go._internal.time.Time_duration.Duration):go._internal.time.Time_duration.Duration {
        @:recv var _d:go._internal.time.Time_duration.Duration = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L819"
        if ((_m <= (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L820"
            return _d;
        };
        var _r = (_d % _m : go._internal.time.Time_duration.Duration);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L823"
        if ((_d < (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
            _r = -_r;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L825"
            if (go._internal.time.Time__lessthanhalf._lessThanHalf(_r, _m)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L826"
                return (_d + _r : go._internal.time.Time_duration.Duration);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L828"
            {
                var _d1 = ((_d - _m : go._internal.time.Time_duration.Duration) + _r : go._internal.time.Time_duration.Duration);
                if ((_d1 < _d : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L829"
                    return _d1;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L831"
            return (-9223372036854775808i64 : go._internal.time.Time_duration.Duration);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L833"
        if (go._internal.time.Time__lessthanhalf._lessThanHalf(_r, _m)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L834"
            return (_d - _r : go._internal.time.Time_duration.Duration);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L836"
        {
            var _d1 = ((_d + _m : go._internal.time.Time_duration.Duration) - _r : go._internal.time.Time_duration.Duration);
            if ((_d1 > _d : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L837"
                return _d1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L839"
        return (9223372036854775807i64 : go._internal.time.Time_duration.Duration);
    }
    @:keep
    @:tdfield
    static public function truncate( _d:go._internal.time.Time_duration.Duration, _m:go._internal.time.Time_duration.Duration):go._internal.time.Time_duration.Duration {
        @:recv var _d:go._internal.time.Time_duration.Duration = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L800"
        if ((_m <= (0i64 : go._internal.time.Time_duration.Duration) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L801"
            return _d;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L803"
        return (_d - (_d % _m : go._internal.time.Time_duration.Duration) : go._internal.time.Time_duration.Duration);
    }
    @:keep
    @:tdfield
    static public function hours( _d:go._internal.time.Time_duration.Duration):go.GoFloat64 {
        @:recv var _d:go._internal.time.Time_duration.Duration = _d;
        var _hour = (_d / (3600000000000i64 : go._internal.time.Time_duration.Duration) : go._internal.time.Time_duration.Duration);
        var _nsec = (_d % (3600000000000i64 : go._internal.time.Time_duration.Duration) : go._internal.time.Time_duration.Duration);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L794"
        return ((_hour : go.GoFloat64) + ((_nsec : go.GoFloat64) / (3.6e+12 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64);
    }
    @:keep
    @:tdfield
    static public function minutes( _d:go._internal.time.Time_duration.Duration):go.GoFloat64 {
        @:recv var _d:go._internal.time.Time_duration.Duration = _d;
        var _min = (_d / (60000000000i64 : go._internal.time.Time_duration.Duration) : go._internal.time.Time_duration.Duration);
        var _nsec = (_d % (60000000000i64 : go._internal.time.Time_duration.Duration) : go._internal.time.Time_duration.Duration);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L787"
        return ((_min : go.GoFloat64) + ((_nsec : go.GoFloat64) / (6e+10 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64);
    }
    @:keep
    @:tdfield
    static public function seconds( _d:go._internal.time.Time_duration.Duration):go.GoFloat64 {
        @:recv var _d:go._internal.time.Time_duration.Duration = _d;
        var _sec = (_d / (1000000000i64 : go._internal.time.Time_duration.Duration) : go._internal.time.Time_duration.Duration);
        var _nsec = (_d % (1000000000i64 : go._internal.time.Time_duration.Duration) : go._internal.time.Time_duration.Duration);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L780"
        return ((_sec : go.GoFloat64) + ((_nsec : go.GoFloat64) / (1e+09 : go.GoFloat64) : go.GoFloat64) : go.GoFloat64);
    }
    @:keep
    @:tdfield
    static public function milliseconds( _d:go._internal.time.Time_duration.Duration):go.GoInt64 {
        @:recv var _d:go._internal.time.Time_duration.Duration = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L765"
        return ((_d : go.GoInt64) / (1000000i64 : go.GoInt64) : go.GoInt64);
    }
    @:keep
    @:tdfield
    static public function microseconds( _d:go._internal.time.Time_duration.Duration):go.GoInt64 {
        @:recv var _d:go._internal.time.Time_duration.Duration = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L762"
        return ((_d : go.GoInt64) / (1000i64 : go.GoInt64) : go.GoInt64);
    }
    @:keep
    @:tdfield
    static public function nanoseconds( _d:go._internal.time.Time_duration.Duration):go.GoInt64 {
        @:recv var _d:go._internal.time.Time_duration.Duration = _d;
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L759"
        return (_d : go.GoInt64);
    }
    @:keep
    @:tdfield
    static public function string( _d:go._internal.time.Time_duration.Duration):go.GoString {
        @:recv var _d:go._internal.time.Time_duration.Duration = _d;
        var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(32, 32).__setNumber32__();
        var _w = (_buf.length : go.GoInt);
        var _u = (_d : go.GoUInt64);
        var _neg = (_d < (0i64 : go._internal.time.Time_duration.Duration) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L651"
        if (_neg) {
            _u = -_u;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L655"
        if ((_u < ((1000000000i64 : go._internal.time.Time_duration.Duration) : go.GoUInt64) : Bool)) {
            var _prec:go.GoInt = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L659"
            _w--;
            _buf[(_w : go.GoInt)] = (115 : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L661"
            _w--;
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L662"
            if (_u == ((0i64 : go.GoUInt64))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L664"
                return ("0s" : go.GoString);
            } else if ((_u < ((1000i64 : go._internal.time.Time_duration.Duration) : go.GoUInt64) : Bool)) {
                _prec = (0 : go.GoInt);
                _buf[(_w : go.GoInt)] = (110 : go.GoUInt8);
            } else if ((_u < ((1000000i64 : go._internal.time.Time_duration.Duration) : go.GoUInt64) : Bool)) {
                _prec = (3 : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L673"
                _w--;
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L674"
                (_buf.__slice__(_w) : go.Slice<go.GoUInt8>).__copyTo__(("µ" : go.GoString));
            } else {
                _prec = (6 : go.GoInt);
                _buf[(_w : go.GoInt)] = (109 : go.GoUInt8);
            };
            {
                var __tmp__ = go._internal.time.Time__fmtfrac._fmtFrac((_buf.__slice__(0, _w) : go.Slice<go.GoUInt8>), _u, _prec);
                _w = @:tmpset0 __tmp__._0;
                _u = @:tmpset0 __tmp__._1;
            };
            _w = go._internal.time.Time__fmtint._fmtInt((_buf.__slice__(0, _w) : go.Slice<go.GoUInt8>), _u);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L683"
            _w--;
            _buf[(_w : go.GoInt)] = (115 : go.GoUInt8);
            {
                var __tmp__ = go._internal.time.Time__fmtfrac._fmtFrac((_buf.__slice__(0, _w) : go.Slice<go.GoUInt8>), _u, (9 : go.GoInt));
                _w = @:tmpset0 __tmp__._0;
                _u = @:tmpset0 __tmp__._1;
            };
            _w = go._internal.time.Time__fmtint._fmtInt((_buf.__slice__(0, _w) : go.Slice<go.GoUInt8>), (_u % (60i64 : go.GoUInt64) : go.GoUInt64));
            _u = (_u / ((60i64 : go.GoUInt64)) : go.GoUInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L693"
            if ((_u > (0i64 : go.GoUInt64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L694"
                _w--;
                _buf[(_w : go.GoInt)] = (109 : go.GoUInt8);
                _w = go._internal.time.Time__fmtint._fmtInt((_buf.__slice__(0, _w) : go.Slice<go.GoUInt8>), (_u % (60i64 : go.GoUInt64) : go.GoUInt64));
                _u = (_u / ((60i64 : go.GoUInt64)) : go.GoUInt64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L701"
                if ((_u > (0i64 : go.GoUInt64) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L702"
                    _w--;
                    _buf[(_w : go.GoInt)] = (104 : go.GoUInt8);
                    _w = go._internal.time.Time__fmtint._fmtInt((_buf.__slice__(0, _w) : go.Slice<go.GoUInt8>), _u);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L709"
        if (_neg) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L710"
            _w--;
            _buf[(_w : go.GoInt)] = (45 : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/time/time.go#L714"
        return ((_buf.__slice__(_w) : go.Slice<go.GoUInt8>) : go.GoString)?.__copy__();
    }
}
