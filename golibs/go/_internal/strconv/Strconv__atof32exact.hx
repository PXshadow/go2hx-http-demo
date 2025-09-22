package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _atof32exact(_mantissa:go.GoUInt64, _exp:go.GoInt, _neg:Bool):{ var _0 : go.GoFloat32; var _1 : Bool; } {
        var _f = (0 : go.GoFloat32), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L464"
        if ((_mantissa >> go._internal.strconv.Strconv__float32info._float32info._mantbits : go.GoUInt64) != ((0i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L465"
            return { _0 : _f, _1 : _ok };
        };
        _f = (_mantissa : go.GoFloat32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L468"
        if (_neg) {
            _f = -_f;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L471"
        if (_exp == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L473"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat32; var _1 : Bool; } = { _0 : _f, _1 : true };
                _f = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        } else if (((_exp > (0 : go.GoInt) : Bool) && (_exp <= (17 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L479"
            if ((_exp > (10 : go.GoInt) : Bool)) {
                _f = (_f * (go._internal.strconv.Strconv__float32pow10._float32pow10[((_exp - (10 : go.GoInt) : go.GoInt) : go.GoInt)]) : go.GoFloat32);
                _exp = (10 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L483"
            if (((_f > (1e+07 : go.GoFloat64) : Bool) || (_f < (-1e+07 : go.GoFloat64) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L485"
                return { _0 : _f, _1 : _ok };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L487"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat32; var _1 : Bool; } = { _0 : (_f * go._internal.strconv.Strconv__float32pow10._float32pow10[(_exp : go.GoInt)] : go.GoFloat32), _1 : true };
                _f = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        } else if (((_exp < (0 : go.GoInt) : Bool) && (_exp >= (-10 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L489"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat32; var _1 : Bool; } = { _0 : (_f / go._internal.strconv.Strconv__float32pow10._float32pow10[(-_exp : go.GoInt)] : go.GoFloat32), _1 : true };
                _f = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/atof.go#L491"
        return { _0 : _f, _1 : _ok };
    }
