package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _eiselLemire32(_man:go.GoUInt64, _exp10:go.GoInt, _neg:Bool):{ var _0 : go.GoFloat32; var _1 : Bool; } {
        var _f = (0 : go.GoFloat32), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L105"
        if (_man == ((0i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L106"
            if (_neg) {
                _f = go._internal.math.Math_float32frombits.float32frombits((-2147483648u32 : go.GoUInt32));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L109"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat32; var _1 : Bool; } = { _0 : _f, _1 : true };
                _f = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L111"
        if (((_exp10 < (-348 : go.GoInt) : Bool) || ((347 : go.GoInt) < _exp10 : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L112"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat32; var _1 : Bool; } = { _0 : (0 : go.GoFloat64), _1 : false };
                _f = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        var _clz = (go._internal.math.bits.Bits_leadingzeros64.leadingZeros64(_man) : go.GoInt);
        _man = (_man << ((_clz : go.GoUInt)) : go.GoUInt64);
        {};
        var _retExp2 = (((((((217706 : go.GoInt) * _exp10 : go.GoInt) >> (16i64 : go.GoUInt64) : go.GoInt) + (64 : go.GoInt) : go.GoInt) + (127 : go.GoInt) : go.GoInt) : go.GoUInt64) - (_clz : go.GoUInt64) : go.GoUInt64);
        var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_man, go._internal.strconv.Strconv__detailedpowersoften._detailedPowersOfTen[(_exp10 - (-348 : go.GoInt) : go.GoInt)][(1 : go.GoInt)]), _xHi:go.GoUInt64 = __tmp__._0, _xLo:go.GoUInt64 = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L125"
        if ((((_xHi & (274877906943i64 : go.GoUInt64) : go.GoUInt64) == (274877906943i64 : go.GoUInt64)) && ((_xLo + _man : go.GoUInt64) < _man : Bool) : Bool)) {
            var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_man, go._internal.strconv.Strconv__detailedpowersoften._detailedPowersOfTen[(_exp10 - (-348 : go.GoInt) : go.GoInt)][(0 : go.GoInt)]), _yHi:go.GoUInt64 = __tmp__._0, _yLo:go.GoUInt64 = __tmp__._1;
            var __tv0 = (_xHi : go.GoUInt64), __tv1 = (_xLo + _yHi : go.GoUInt64);
var _mergedLo = __tv1, _mergedHi = __tv0;
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L128"
            if ((_mergedLo < _xLo : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L129"
                _mergedHi++;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L131"
            if ((((_mergedHi & (274877906943i64 : go.GoUInt64) : go.GoUInt64) == ((274877906943i64 : go.GoUInt64)) && (_mergedLo + (1i64 : go.GoUInt64) : go.GoUInt64) == ((0i64 : go.GoUInt64)) : Bool) && ((_yLo + _man : go.GoUInt64) < _man : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L132"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat32; var _1 : Bool; } = { _0 : (0 : go.GoFloat64), _1 : false };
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
        var _retMantissa = (_xHi >> ((_msb + (38i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        _retExp2 = (_retExp2 - (((1i64 : go.GoUInt64) ^ _msb : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L143"
        if (((_xLo == ((0i64 : go.GoUInt64)) && (_xHi & (274877906943i64 : go.GoUInt64) : go.GoUInt64) == ((0i64 : go.GoUInt64)) : Bool) && ((_retMantissa & (3i64 : go.GoUInt64) : go.GoUInt64) == (1i64 : go.GoUInt64)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L144"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat32; var _1 : Bool; } = { _0 : (0 : go.GoFloat64), _1 : false };
                _f = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        _retMantissa = (_retMantissa + ((_retMantissa & (1i64 : go.GoUInt64) : go.GoUInt64)) : go.GoUInt64);
        _retMantissa = (_retMantissa >> ((1i64 : go.GoUInt64)) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L150"
        if (((_retMantissa >> (24i64 : go.GoUInt64) : go.GoUInt64) > (0i64 : go.GoUInt64) : Bool)) {
            _retMantissa = (_retMantissa >> ((1i64 : go.GoUInt64)) : go.GoUInt64);
            _retExp2 = (_retExp2 + ((1i64 : go.GoUInt64)) : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L159"
        if (((_retExp2 - (1i64 : go.GoUInt64) : go.GoUInt64) >= (254i64 : go.GoUInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L160"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat32; var _1 : Bool; } = { _0 : (0 : go.GoFloat64), _1 : false };
                _f = __tmp__._0;
                _ok = __tmp__._1;
                __tmp__;
            };
        };
        var _retBits = ((_retExp2 << (23i64 : go.GoUInt64) : go.GoUInt64) | (_retMantissa & (8388607i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L163"
        if (_neg) {
            _retBits = (_retBits | ((2147483648i64 : go.GoUInt64)) : go.GoUInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/eisel_lemire.go#L166"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoFloat32; var _1 : Bool; } = { _0 : go._internal.math.Math_float32frombits.float32frombits((_retBits : go.GoUInt32)), _1 : true };
            _f = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
