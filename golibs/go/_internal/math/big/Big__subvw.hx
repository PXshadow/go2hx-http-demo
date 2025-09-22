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
function _subVW(_z:go.Slice<go._internal.math.big.Big_word.Word>, _x:go.Slice<go._internal.math.big.Big_word.Word>, _y:go._internal.math.big.Big_word.Word):go._internal.math.big.Big_word.Word {
        var _c = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word);
        var _fn = go._internal.math.big.Big__subvw_g._subVW_g;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith_decl_pure.go#L30"
        if (((_z.length) > (32 : go.GoInt) : Bool)) {
            _fn = go._internal.math.big.Big__subvwlarge._subVWlarge;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith_decl_pure.go#L33"
        return _c = _fn(_z, _x, _y);
    }
