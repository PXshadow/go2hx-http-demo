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
function _addMulVVW_g(_z:go.Slice<go._internal.math.big.Big_word.Word>, _x:go.Slice<go._internal.math.big.Big_word.Word>, _y:go._internal.math.big.Big_word.Word):go._internal.math.big.Big_word.Word {
        var _c = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L199"
        {
            var _i = (0 : go.GoInt);
            while (((_i < (_z.length) : Bool) && (_i < (_x.length) : Bool) : Bool)) {
                var __tmp__ = go._internal.math.big.Big__muladdwww_g._mulAddWWW_g(_x[(_i : go.GoInt)], _y, _z[(_i : go.GoInt)]), _z1:go._internal.math.big.Big_word.Word = __tmp__._0, _z0:go._internal.math.big.Big_word.Word = __tmp__._1;
var __tmp__ = go._internal.math.bits.Bits_add.add((_z0 : go.GoUInt), (_c : go.GoUInt), (0u32 : go.GoUInt)), _lo:go.GoUInt = __tmp__._0, _cc:go.GoUInt = __tmp__._1;
{
                    final __tmp__0 = (_cc : go._internal.math.big.Big_word.Word);
                    final __tmp__1 = (_lo : go._internal.math.big.Big_word.Word);
                    final __tmp__2 = _z;
                    final __tmp__3 = (_i : go.GoInt);
                    _c = @:binopAssign __tmp__0;
                    __tmp__2[__tmp__3] = @:binopAssign __tmp__1;
                };
_c = (_c + (_z1) : go._internal.math.big.Big_word.Word);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L205"
        return _c;
    }
