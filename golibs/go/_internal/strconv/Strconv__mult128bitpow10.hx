package go._internal.strconv;
import go._internal.errors.Errors;
import go._internal.math.Math;
import go._internal.math.bits.Bits;
import go._internal.unicode.utf8.Utf8;
function _mult128bitPow10(_m:go.GoUInt64, _e2:go.GoInt, _q:go.GoInt):{ var _0 : go.GoUInt64; var _1 : go.GoInt; var _2 : Bool; } {
        var _resM = (0 : go.GoUInt64), _resE = (0 : go.GoInt), _exact = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L523"
        if (_q == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L525"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : go.GoInt; var _2 : Bool; } = { _0 : (_m << (8i64 : go.GoUInt64) : go.GoUInt64), _1 : (_e2 - (8 : go.GoInt) : go.GoInt), _2 : true };
                _resM = __tmp__._0;
                _resE = __tmp__._1;
                _exact = __tmp__._2;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L527"
        if (((_q < (-348 : go.GoInt) : Bool) || ((347 : go.GoInt) < _q : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L529"
            throw new go.AnyInterface(("mult128bitPow10: power of 10 is out of range" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _pow = go._internal.strconv.Strconv__detailedpowersoften._detailedPowersOfTen[(_q - (-348 : go.GoInt) : go.GoInt)]?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L532"
        if ((_q < (0 : go.GoInt) : Bool)) {
            _pow[(0 : go.GoInt)] = (_pow[(0 : go.GoInt)] + ((1i64 : go.GoUInt64)) : go.GoUInt64);
        };
        _e2 = (_e2 + (((go._internal.strconv.Strconv__mulbylog10log2._mulByLog10Log2(_q) - (127 : go.GoInt) : go.GoInt) + (119 : go.GoInt) : go.GoInt)) : go.GoInt);
        var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_m, _pow[(0 : go.GoInt)]), _l1:go.GoUInt64 = __tmp__._0, _l0:go.GoUInt64 = __tmp__._1;
        var __tmp__ = go._internal.math.bits.Bits_mul64.mul64(_m, _pow[(1 : go.GoInt)]), _h1:go.GoUInt64 = __tmp__._0, _h0:go.GoUInt64 = __tmp__._1;
        var __tmp__ = go._internal.math.bits.Bits_add64.add64(_l1, _h0, (0i64 : go.GoUInt64)), _mid:go.GoUInt64 = __tmp__._0, _carry:go.GoUInt64 = __tmp__._1;
        _h1 = (_h1 + (_carry) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/strconv/ftoaryu.go#L543"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoUInt64; var _1 : go.GoInt; var _2 : Bool; } = { _0 : ((_h1 << (9i64 : go.GoUInt64) : go.GoUInt64) | (_mid >> (55i64 : go.GoUInt64) : go.GoUInt64) : go.GoUInt64), _1 : _e2, _2 : (((_mid << (9i64 : go.GoUInt64) : go.GoUInt64) == (0i64 : go.GoUInt64)) && (_l0 == (0i64 : go.GoUInt64)) : Bool) };
            _resM = __tmp__._0;
            _resE = __tmp__._1;
            _exact = __tmp__._2;
            __tmp__;
        };
    }
