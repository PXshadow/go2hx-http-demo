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
function _divWW(_x1:go._internal.math.big.Big_word.Word, _x0:go._internal.math.big.Big_word.Word, _y:go._internal.math.big.Big_word.Word, _m:go._internal.math.big.Big_word.Word):{ var _0 : go._internal.math.big.Big_word.Word; var _1 : go._internal.math.big.Big_word.Word; } {
        var _q = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word), _r = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word);
        var _s = (go._internal.math.big.Big__nlz._nlz(_y) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L213"
        if (_s != ((0u32 : go.GoUInt))) {
            _x1 = ((_x1 << _s : go._internal.math.big.Big_word.Word) | (_x0 >> (((32u32 : go.GoUInt) - _s : go.GoUInt)) : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
            _x0 = (_x0 << (_s) : go._internal.math.big.Big_word.Word);
            _y = (_y << (_s) : go._internal.math.big.Big_word.Word);
        };
        var _d = (_y : go.GoUInt);
        var __tmp__ = go._internal.math.bits.Bits_mul.mul((_m : go.GoUInt), (_x1 : go.GoUInt)), _t1:go.GoUInt = __tmp__._0, _t0:go.GoUInt = __tmp__._1;
        var __tmp__ = go._internal.math.bits.Bits_add.add(_t0, (_x0 : go.GoUInt), (0u32 : go.GoUInt)), __7:go.GoUInt = __tmp__._0, _c:go.GoUInt = __tmp__._1;
        {
            var __tmp__ = go._internal.math.bits.Bits_add.add(_t1, (_x1 : go.GoUInt), _c);
            _t1 = @:tmpset0 __tmp__._0;
        };
        var _qq = (_t1 : go.GoUInt);
        var __tmp__ = go._internal.math.bits.Bits_mul.mul(_d, _qq), _dq1:go.GoUInt = __tmp__._0, _dq0:go.GoUInt = __tmp__._1;
        var __tmp__ = go._internal.math.bits.Bits_sub.sub((_x0 : go.GoUInt), _dq0, (0u32 : go.GoUInt)), _r0:go.GoUInt = __tmp__._0, _b:go.GoUInt = __tmp__._1;
        var __tmp__ = go._internal.math.bits.Bits_sub.sub((_x1 : go.GoUInt), _dq1, _b), _r1:go.GoUInt = __tmp__._0, __8:go.GoUInt = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L258"
        if (_r1 != ((0u32 : go.GoUInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L259"
            _qq++;
            _r0 = (_r0 - (_d) : go.GoUInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L263"
        if ((_r0 >= _d : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L264"
            _qq++;
            _r0 = (_r0 - (_d) : go.GoUInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/arith.go#L267"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.math.big.Big_word.Word; var _1 : go._internal.math.big.Big_word.Word; } = { _0 : (_qq : go._internal.math.big.Big_word.Word), _1 : ((_r0 >> _s : go.GoUInt) : go._internal.math.big.Big_word.Word) };
            _q = __tmp__._0;
            _r = __tmp__._1;
            __tmp__;
        };
    }
