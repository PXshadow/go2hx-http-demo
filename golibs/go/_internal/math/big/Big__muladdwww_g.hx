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
function _mulAddWWW_g(_x:go._internal.math.big.Big_word.Word, _y:go._internal.math.big.Big_word.Word, _c:go._internal.math.big.Big_word.Word):{ var _0 : go._internal.math.big.Big_word.Word; var _1 : go._internal.math.big.Big_word.Word; } {
        var _z1 = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word), _z0 = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word);
        var __tmp__ = go._internal.math.bits.Bits_mul.mul((_x : go.GoUInt), (_y : go.GoUInt)), _hi:go.GoUInt = __tmp__._0, _lo:go.GoUInt = __tmp__._1;
        var _cc:go.GoUInt = (0 : go.GoUInt);
        {
            var __tmp__ = go._internal.math.bits.Bits_add.add(_lo, (_c : go.GoUInt), (0u32 : go.GoUInt));
            _lo = @:tmpset0 __tmp__._0;
            _cc = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L54"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.math.big.Big_word.Word; var _1 : go._internal.math.big.Big_word.Word; } = { _0 : ((_hi + _cc : go.GoUInt) : go._internal.math.big.Big_word.Word), _1 : (_lo : go._internal.math.big.Big_word.Word) };
            _z1 = __tmp__._0;
            _z0 = __tmp__._1;
            __tmp__;
        };
    }
