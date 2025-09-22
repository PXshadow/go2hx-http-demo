package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _atof64exact(_mantissa:go.GoUInt64, _exp:go.GoInt, _neg:Bool):{ var _0 : go.GoFloat64; var _1 : Bool; } {
        var _f = (0 : go.GoFloat64), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L430"
        if ((_mantissa >> go._internal.strconv.Strconv__float64info._float64info._mantbits : go.GoUInt64) != ((0i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L431"
            return { _0 : _f, _1 : _ok };
        };
        _f = (_mantissa : go.GoFloat64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L434"
        if (_neg) {
            _f = -_f;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L437"
        if (_exp == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L440"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : Bool; } = { _0 : _f, _1 : true };
                _f = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        } else if (((_exp > (0 : go.GoInt) : Bool) && (_exp <= (37 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L446"
            if ((_exp > (22 : go.GoInt) : Bool)) {
                _f = (_f * (go._internal.strconv.Strconv__float64pow10._float64pow10[((_exp - (22 : go.GoInt) : go.GoInt) : go.GoInt)]) : go.GoFloat64);
                _exp = (22 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L450"
            if (((_f > (1e+15 : go.GoFloat64) : Bool) || (_f < (-1e+15 : go.GoFloat64) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L452"
                return { _0 : _f, _1 : _ok };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L454"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : Bool; } = { _0 : (_f * go._internal.strconv.Strconv__float64pow10._float64pow10[(_exp : go.GoInt)] : go.GoFloat64), _1 : true };
                _f = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        } else if (((_exp < (0 : go.GoInt) : Bool) && (_exp >= (-22 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L456"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : Bool; } = { _0 : (_f / go._internal.strconv.Strconv__float64pow10._float64pow10[(-_exp : go.GoInt)] : go.GoFloat64), _1 : true };
                _f = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L458"
        return { _0 : _f, _1 : _ok };
    }
