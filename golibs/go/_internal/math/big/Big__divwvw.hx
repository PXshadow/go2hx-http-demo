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
function _divWVW(_z:go.Slice<go._internal.math.big.Big_word.Word>, _xn:go._internal.math.big.Big_word.Word, _x:go.Slice<go._internal.math.big.Big_word.Word>, _y:go._internal.math.big.Big_word.Word):go._internal.math.big.Big_word.Word {
        var _r = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word);
        _r = _xn;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L576"
        if ((_x.length) == ((1 : go.GoInt))) {
            var __tmp__ = go._internal.math.bits.Bits_div.div((_r : go.GoUInt), (_x[(0 : go.GoInt)] : go.GoUInt), (_y : go.GoUInt)), _qq:go.GoUInt = __tmp__._0, _rr:go.GoUInt = __tmp__._1;
            _z[(0 : go.GoInt)] = (_qq : go._internal.math.big.Big_word.Word);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L579"
            return _r = (_rr : go._internal.math.big.Big_word.Word);
        };
        var _rec = (go._internal.math.big.Big__reciprocalword._reciprocalWord(_y) : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L582"
        {
            var _i = ((_z.length) - (1 : go.GoInt) : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                {
                    var __tmp__ = go._internal.math.big.Big__divww._divWW(_r, _x[(_i : go.GoInt)], _y, _rec);
                    _z[(_i : go.GoInt)] = @:tmpset0 __tmp__._0;
                    _r = @:tmpset0 __tmp__._1;
                };
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L585"
        return _r;
    }
