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
function _basicMul(_z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L199"
        (_z.__slice__((0 : go.GoInt), ((_x.length) + (_y.length) : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat)._clear();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L200"
        if (_y != null) for (_i => _d in _y) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L201"
            if (_d != ((0u32 : go._internal.math.big.Big_word.Word))) {
                _z[((_x.length) + _i : go.GoInt)] = go._internal.math.big.Big__addmulvvw._addMulVVW((_z.__slice__(_i, (_i + (_x.length) : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat), _x, _d);
            };
        };
    }
