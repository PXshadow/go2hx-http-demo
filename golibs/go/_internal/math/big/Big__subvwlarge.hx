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
function _subVWlarge(_z:go.Slice<go._internal.math.big.Big_word.Word>, _x:go.Slice<go._internal.math.big.Big_word.Word>, _y:go._internal.math.big.Big_word.Word):go._internal.math.big.Big_word.Word {
        var _c = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word);
        _c = _y;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L134"
        {
            var _i = (0 : go.GoInt);
            while (((_i < (_z.length) : Bool) && (_i < (_x.length) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L135"
                if (_c == ((0u32 : go._internal.math.big.Big_word.Word))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L136"
                    (_z.__slice__(_i) : go.Slice<go._internal.math.big.Big_word.Word>).__copyTo__((_x.__slice__(_i) : go.Slice<go._internal.math.big.Big_word.Word>));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L137"
                    return _c;
                };
var __tmp__ = go._internal.math.bits.Bits_sub.sub((_x[(_i : go.GoInt)] : go.GoUInt), (_c : go.GoUInt), (0u32 : go.GoUInt)), _zi:go.GoUInt = __tmp__._0, _cc:go.GoUInt = __tmp__._1;
_z[(_i : go.GoInt)] = (_zi : go._internal.math.big.Big_word.Word);
_c = (_cc : go._internal.math.big.Big_word.Word);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L143"
        return _c;
    }
