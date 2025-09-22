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
function _shlVU_g(_z:go.Slice<go._internal.math.big.Big_word.Word>, _x:go.Slice<go._internal.math.big.Big_word.Word>, _s:go.GoUInt):go._internal.math.big.Big_word.Word {
        var _c = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L147"
        if (_s == ((0u32 : go.GoUInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L148"
            _z.__copyTo__(_x);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L149"
            return _c;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L151"
        if ((_z.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L152"
            return _c;
        };
        _s = (_s & ((31u32 : go.GoUInt)) : go.GoUInt);
        var __349 = ((32u32 : go.GoUInt) - _s : go.GoUInt);
        __349 = (__349 & ((31u32 : go.GoUInt)) : go.GoUInt);
        _c = (_x[((_z.length) - (1 : go.GoInt) : go.GoInt)] >> __349 : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L158"
        {
            var _i = ((_z.length) - (1 : go.GoInt) : go.GoInt);
            while ((_i > (0 : go.GoInt) : Bool)) {
                _z[(_i : go.GoInt)] = ((_x[(_i : go.GoInt)] << _s : go._internal.math.big.Big_word.Word) | (_x[(_i - (1 : go.GoInt) : go.GoInt)] >> __349 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
                _i--;
            };
        };
        _z[(0 : go.GoInt)] = (_x[(0 : go.GoInt)] << _s : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L162"
        return _c;
    }
