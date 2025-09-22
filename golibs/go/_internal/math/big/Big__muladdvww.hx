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
function _mulAddVWW(_z:go.Slice<go._internal.math.big.Big_word.Word>, _x:go.Slice<go._internal.math.big.Big_word.Word>, _y:go._internal.math.big.Big_word.Word, _r:go._internal.math.big.Big_word.Word):go._internal.math.big.Big_word.Word {
        var _c = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith_decl_pure.go#L45"
        return _c = go._internal.math.big.Big__muladdvww_g._mulAddVWW_g(_z, _x, _y, _r);
    }
