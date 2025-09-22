package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _eiselLemire64(_man:go.GoUInt64, _exp10:go.GoInt, _neg:Bool):{ var _0 : go.GoFloat64; var _1 : Bool; } {
        var _f = (0 : go.GoFloat64), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L30"
        if (_man == ((0i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L31"
            if (_neg) {
                _f = go._internal.math.Math_float64frombits.float64frombits((-9223372036854775808i64 : go.GoUInt64));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L34"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : Bool; } = { _0 : _f, _1 : true };
                _f = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L36"
        if (((_exp10 < (-348 : go.GoInt) : Bool) || ((347 : go.GoInt) < _exp10 : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L37"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : Bool; } = { _0 : (0 : go.GoFloat64), _1 : false };
                _f = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        var _clz = (go._internal.math.bits.Bits_leadingzeros64.leadingZeros64(_man) : go.GoInt);
        _man = (_man << ((_clz : go.GoUInt)) : go.GoUInt64);
        {};
        var _retExp2 = (((((((217706 : go.GoInt) * _exp10 : go.GoInt) >> (16i64 : go.GoUInt64) : go.GoInt) + (64 : go.GoInt) : go.GoInt) + (1023 : go.GoInt) : go.GoInt) : go.GoUInt64) - (_clz : go.GoUInt64) : go.GoUInt64);
        var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_man, go._internal.strconv.Strconv__detailedpowersoften._detailedPowersOfTen[(_exp10 - (-348 : go.GoInt) : go.GoInt)][(1 : go.GoInt)]), _xHi:go.GoUInt64 = __tmp__._0, _xLo:go.GoUInt64 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L50"
        if ((((_xHi & (511i64 : go.GoUInt64) : go.GoUInt64) == (511i64 : go.GoUInt64)) && ((_xLo + _man : go.GoUInt64) < _man : Bool) : Bool)) {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_man, go._internal.strconv.Strconv__detailedpowersoften._detailedPowersOfTen[(_exp10 - (-348 : go.GoInt) : go.GoInt)][(0 : go.GoInt)]), _yHi:go.GoUInt64 = __tmp__._0, _yLo:go.GoUInt64 = __tmp__._1;
            var __tv0 = (_xHi : go.GoUInt64), __tv1 = (_xLo + _yHi : go.GoUInt64);
var _mergedLo = __tv1, _mergedHi = __tv0;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L53"
            if ((_mergedLo < _xLo : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L54"
                _mergedHi++;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L56"
            if ((((_mergedHi & (511i64 : go.GoUInt64) : go.GoUInt64) == ((511i64 : go.GoUInt64)) && (_mergedLo + (1i64 : go.GoUInt64) : go.GoUInt64) == ((0i64 : go.GoUInt64)) : Bool) && ((_yLo + _man : go.GoUInt64) < _man : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L57"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : Bool; } = { _0 : (0 : go.GoFloat64), _1 : false };
                    _f = __tmp__._0;
                    _ok = __tmp__._1;
                    __tmp__;
                };
            };
            {
                final __tmp__0 = _mergedHi;
                final __tmp__1 = _mergedLo;
                _xHi = @:binopAssign __tmp__0;
                _xLo = @:binopAssign __tmp__1;
            };
        };
        var _msb = (_xHi >> (63i64 : go.GoUInt64) : go.GoUInt64);
        var _retMantissa = (_xHi >> ((_msb + (9i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        _retExp2 = (_retExp2 - (((1i64 : go.GoUInt64) ^ _msb : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L68"
        if (((_xLo == ((0i64 : go.GoUInt64)) && (_xHi & (511i64 : go.GoUInt64) : go.GoUInt64) == ((0i64 : go.GoUInt64)) : Bool) && ((_retMantissa & (3i64 : go.GoUInt64) : go.GoUInt64) == (1i64 : go.GoUInt64)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L69"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : Bool; } = { _0 : (0 : go.GoFloat64), _1 : false };
                _f = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        _retMantissa = (_retMantissa + ((_retMantissa & (1i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        _retMantissa = (_retMantissa >> ((1i64 : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L75"
        if (((_retMantissa >> (53i64 : go.GoUInt64) : go.GoUInt64) > (0i64 : go.GoUInt64) : Bool)) {
            _retMantissa = (_retMantissa >> ((1i64 : go.GoUInt64)) : go.GoUInt64);
            _retExp2 = (_retExp2 + ((1i64 : go.GoUInt64)) : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L84"
        if (((_retExp2 - (1i64 : go.GoUInt64) : go.GoUInt64) >= (2046i64 : go.GoUInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L85"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : Bool; } = { _0 : (0 : go.GoFloat64), _1 : false };
                _f = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        var _retBits = ((_retExp2 << (52i64 : go.GoUInt64) : go.GoUInt64) | (_retMantissa & (4503599627370495i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L88"
        if (_neg) {
            _retBits = (_retBits | ((-9223372036854775808i64 : go.GoUInt64)) : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L91"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat64; var _1 : Bool; } = { _0 : go._internal.math.Math_float64frombits.float64frombits(_retBits), _1 : true };
            _f = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
