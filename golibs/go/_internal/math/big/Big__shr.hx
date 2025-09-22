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
function _shr(_x:go.Ref<go._internal.math.big.Big_t_decimal.T_decimal>, _s:go.GoUInt):Void {
        var _r = (0 : go.GoInt);
        var _n:go._internal.math.big.Big_word.Word = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L110"
        while ((((_n >> _s : go._internal.math.big.Big_word.Word) == (0u32 : go._internal.math.big.Big_word.Word)) && (_r < ((@:checkr _x ?? throw "null pointer dereference")._mant.length) : Bool) : Bool)) {
            var _ch = ((@:checkr _x ?? throw "null pointer dereference")._mant[(_r : go.GoInt)] : go._internal.math.big.Big_word.Word);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L112"
            _r++;
            _n = (((_n * (10u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) + _ch : go._internal.math.big.Big_word.Word) - (48u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L115"
        if (_n == ((0u32 : go._internal.math.big.Big_word.Word))) {
            (@:checkr _x ?? throw "null pointer dereference")._mant = ((@:checkr _x ?? throw "null pointer dereference")._mant.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L118"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L120"
        while ((_n >> _s : go._internal.math.big.Big_word.Word) == ((0u32 : go._internal.math.big.Big_word.Word))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L121"
            _r++;
            _n = (_n * ((10u32 : go._internal.math.big.Big_word.Word)) : go._internal.math.big.Big_word.Word);
        };
        (@:checkr _x ?? throw "null pointer dereference")._exp = ((@:checkr _x ?? throw "null pointer dereference")._exp + (((1 : go.GoInt) - _r : go.GoInt)) : go.GoInt);
        var _w = (0 : go.GoInt);
        var _mask = (((1u32 : go._internal.math.big.Big_word.Word) << _s : go._internal.math.big.Big_word.Word) - (1u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L129"
        while ((_r < ((@:checkr _x ?? throw "null pointer dereference")._mant.length) : Bool)) {
            var _ch = ((@:checkr _x ?? throw "null pointer dereference")._mant[(_r : go.GoInt)] : go._internal.math.big.Big_word.Word);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L131"
            _r++;
            var _d = (_n >> _s : go._internal.math.big.Big_word.Word);
            _n = (_n & (_mask) : go._internal.math.big.Big_word.Word);
            (@:checkr _x ?? throw "null pointer dereference")._mant[(_w : go.GoInt)] = ((_d + (48u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L135"
            _w++;
            _n = (((_n * (10u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) + _ch : go._internal.math.big.Big_word.Word) - (48u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L140"
        while (((_n > (0u32 : go._internal.math.big.Big_word.Word) : Bool) && (_w < ((@:checkr _x ?? throw "null pointer dereference")._mant.length) : Bool) : Bool)) {
            var _d = (_n >> _s : go._internal.math.big.Big_word.Word);
            _n = (_n & (_mask) : go._internal.math.big.Big_word.Word);
            (@:checkr _x ?? throw "null pointer dereference")._mant[(_w : go.GoInt)] = ((_d + (48u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L144"
            _w++;
            _n = (_n * (10u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
        };
        (@:checkr _x ?? throw "null pointer dereference")._mant = ((@:checkr _x ?? throw "null pointer dereference")._mant.__slice__(0, _w) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L150"
        while ((_n > (0u32 : go._internal.math.big.Big_word.Word) : Bool)) {
            var _d = (_n >> _s : go._internal.math.big.Big_word.Word);
            _n = (_n & (_mask) : go._internal.math.big.Big_word.Word);
            (@:checkr _x ?? throw "null pointer dereference")._mant = ((@:checkr _x ?? throw "null pointer dereference")._mant.__append__(((_d + (48u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) : go.GoUInt8)) : go.Slice<go.GoUInt8>);
            _n = (_n * (10u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/decimal.go#L157"
        go._internal.math.big.Big__trim._trim(_x);
    }
