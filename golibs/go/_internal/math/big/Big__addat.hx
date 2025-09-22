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
function _addAt(_z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _i:go.GoInt):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L382"
        {
            var _n = (_x.length : go.GoInt);
            if ((_n > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L383"
                {
                    var _c = (go._internal.math.big.Big__addvv._addVV((_z.__slice__(_i, (_i + _n : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat), (_z.__slice__(_i) : go._internal.math.big.Big_t_nat.T_nat), _x) : go._internal.math.big.Big_word.Word);
                    if (_c != ((0u32 : go._internal.math.big.Big_word.Word))) {
                        var _j = (_i + _n : go.GoInt);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L385"
                        if ((_j < (_z.length) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L386"
                            go._internal.math.big.Big__addvw._addVW((_z.__slice__(_j) : go._internal.math.big.Big_t_nat.T_nat), (_z.__slice__(_j) : go._internal.math.big.Big_t_nat.T_nat), _c);
                        };
                    };
                };
            };
        };
    }
