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
function _karatsubaAdd(_z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _n:go.GoInt):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L252"
        {
            var _c = (go._internal.math.big.Big__addvv._addVV((_z.__slice__((0 : go.GoInt), _n) : go._internal.math.big.Big_t_nat.T_nat), _z, _x) : go._internal.math.big.Big_word.Word);
            if (_c != ((0u32 : go._internal.math.big.Big_word.Word))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L253"
                go._internal.math.big.Big__addvw._addVW((_z.__slice__(_n, (_n + (_n >> (1i64 : go.GoUInt64) : go.GoInt) : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat), (_z.__slice__(_n) : go._internal.math.big.Big_t_nat.T_nat), _c);
            };
        };
    }
