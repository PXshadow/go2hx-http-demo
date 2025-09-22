package go._internal.math.big;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.math.Math;
import go._internal.strconv.Strconv;
import go._internal.fmt.Fmt;
import go._internal.encoding.binary.Binary;
import go._internal.strings.Strings;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.math.rand.Rand;
function _lehmerSimulate(a:go.Ref<go._internal.math.big.Big_int_.Int_>, b:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go._internal.math.big.Big_word.Word; var _1 : go._internal.math.big.Big_word.Word; var _2 : go._internal.math.big.Big_word.Word; var _3 : go._internal.math.big.Big_word.Word; var _4 : Bool; } {
        var _u0 = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word), _u1 = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word), _v0 = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word), _v1 = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word), _even = false;
        var _a1:go._internal.math.big.Big_word.Word = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word), _a2:go._internal.math.big.Big_word.Word = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word), _u2:go._internal.math.big.Big_word.Word = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word), _v2:go._internal.math.big.Big_word.Word = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word);
        var _m = ((@:checkr b ?? throw "null pointer dereference")._abs.length : go.GoInt);
        var _n = ((@:checkr a ?? throw "null pointer dereference")._abs.length : go.GoInt);
        var _h = (go._internal.math.big.Big__nlz._nlz((@:checkr a ?? throw "null pointer dereference")._abs[(_n - (1 : go.GoInt) : go.GoInt)]) : go.GoUInt);
        _a1 = (((@:checkr a ?? throw "null pointer dereference")._abs[(_n - (1 : go.GoInt) : go.GoInt)] << _h : go._internal.math.big.Big_word.Word) | ((@:checkr a ?? throw "null pointer dereference")._abs[(_n - (2 : go.GoInt) : go.GoInt)] >> (((32u32 : go.GoUInt) - _h : go.GoUInt)) : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L673"
        if (_n == (_m)) {
            _a2 = (((@:checkr b ?? throw "null pointer dereference")._abs[(_n - (1 : go.GoInt) : go.GoInt)] << _h : go._internal.math.big.Big_word.Word) | ((@:checkr b ?? throw "null pointer dereference")._abs[(_n - (2 : go.GoInt) : go.GoInt)] >> (((32u32 : go.GoUInt) - _h : go.GoUInt)) : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
        } else if (_n == ((_m + (1 : go.GoInt) : go.GoInt))) {
            _a2 = ((@:checkr b ?? throw "null pointer dereference")._abs[(_n - (2 : go.GoInt) : go.GoInt)] >> (((32u32 : go.GoUInt) - _h : go.GoUInt)) : go._internal.math.big.Big_word.Word);
        } else {
            _a2 = (0u32 : go._internal.math.big.Big_word.Word);
        };
        _even = false;
        {
            final __tmp__0 = (0u32 : go._internal.math.big.Big_word.Word);
            final __tmp__1 = (1u32 : go._internal.math.big.Big_word.Word);
            final __tmp__2 = (0u32 : go._internal.math.big.Big_word.Word);
            _u0 = @:binopAssign __tmp__0;
            _u1 = @:binopAssign __tmp__1;
            _u2 = @:binopAssign __tmp__2;
        };
        {
            final __tmp__0 = (0u32 : go._internal.math.big.Big_word.Word);
            final __tmp__1 = (0u32 : go._internal.math.big.Big_word.Word);
            final __tmp__2 = (1u32 : go._internal.math.big.Big_word.Word);
            _v0 = @:binopAssign __tmp__0;
            _v1 = @:binopAssign __tmp__1;
            _v2 = @:binopAssign __tmp__2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L696"
        while (((_a2 >= _v2 : Bool) && ((_a1 - _a2 : go._internal.math.big.Big_word.Word) >= (_v1 + _v2 : go._internal.math.big.Big_word.Word) : Bool) : Bool)) {
            var __tv0 = (_a1 / _a2 : go._internal.math.big.Big_word.Word), __tv1 = (_a1 % _a2 : go._internal.math.big.Big_word.Word);
var _r = __tv1, _q = __tv0;
            {
                final __tmp__0 = _a2;
                final __tmp__1 = _r;
                _a1 = @:binopAssign __tmp__0;
                _a2 = @:binopAssign __tmp__1;
            };
            {
                final __tmp__0 = _u1;
                final __tmp__1 = _u2;
                final __tmp__2 = (_u1 + (_q * _u2 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
                _u0 = @:binopAssign __tmp__0;
                _u1 = @:binopAssign __tmp__1;
                _u2 = @:binopAssign __tmp__2;
            };
            {
                final __tmp__0 = _v1;
                final __tmp__1 = _v2;
                final __tmp__2 = (_v1 + (_q * _v2 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
                _v0 = @:binopAssign __tmp__0;
                _v1 = @:binopAssign __tmp__1;
                _v2 = @:binopAssign __tmp__2;
            };
            _even = !_even;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L703"
        return { _0 : _u0, _1 : _u1, _2 : _v0, _3 : _v1, _4 : _even };
    }
