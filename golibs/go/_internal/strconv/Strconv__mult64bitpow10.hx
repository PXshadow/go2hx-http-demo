package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _mult64bitPow10(_m:go.GoUInt32, _e2:go.GoInt, _q:go.GoInt):{ var _0 : go.GoUInt32; var _1 : go.GoInt; var _2 : Bool; } {
        var _resM = (0 : go.GoUInt32), _resE = (0 : go.GoInt), _exact = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L494"
        if (_q == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L496"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt32; var _1 : go.GoInt; var _2 : Bool; } = { _0 : (_m << (6i64 : go.GoUInt64) : go.GoUInt32), _1 : (_e2 - (6 : go.GoInt) : go.GoInt), _2 : true };
                _resM = __tmp__._0;
                _resE = __tmp__._1;
                _exact = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L498"
        if (((_q < (-348 : go.GoInt) : Bool) || ((347 : go.GoInt) < _q : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L500"
            throw new go.AnyInterface(("mult64bitPow10: power of 10 is out of range" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _pow = (go._internal.strconv.Strconv__detailedpowersoften._detailedPowersOfTen[(_q - (-348 : go.GoInt) : go.GoInt)][(1 : go.GoInt)] : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L503"
        if ((_q < (0 : go.GoInt) : Bool)) {
            _pow = (_pow + ((1i64 : go.GoUInt64)) : go.GoUInt64);
        };
        var __tmp__ = go._internal.math.bits.Bits_mul64.mul64((_m : go.GoUInt64), _pow), _hi:go.GoUInt64 = __tmp__._0, _lo:go.GoUInt64 = __tmp__._1;
        _e2 = (_e2 + (((go._internal.strconv.Strconv__mulbylog10log2._mulByLog10Log2(_q) - (63 : go.GoInt) : go.GoInt) + (57 : go.GoInt) : go.GoInt)) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L509"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt32; var _1 : go.GoInt; var _2 : Bool; } = { _0 : (((_hi << (7i64 : go.GoUInt64) : go.GoUInt64) | (_lo >> (57i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64) : go.GoUInt32), _1 : _e2, _2 : (_lo << (7i64 : go.GoUInt64) : go.GoUInt64) == ((0i64 : go.GoUInt64)) };
            _resM = __tmp__._0;
            _resE = __tmp__._1;
            _exact = __tmp__._2;
            __tmp__;
        };
    }
