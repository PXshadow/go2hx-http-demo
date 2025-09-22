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
function _basicSqr(_z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat):Void {
        var _n = (_x.length : go.GoInt);
        var _tp = go._internal.math.big.Big__getnat._getNat(((2 : go.GoInt) * _n : go.GoInt));
        var _t = (_tp : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L507"
        _t._clear();
        {
            var __tmp__ = go._internal.math.big.Big__mulww._mulWW(_x[(0 : go.GoInt)], _x[(0 : go.GoInt)]);
            _z[(1 : go.GoInt)] = @:tmpset0 __tmp__._0;
            _z[(0 : go.GoInt)] = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L509"
        {
            var _i = (1 : go.GoInt);
            while ((_i < _n : Bool)) {
                var _d = (_x[(_i : go.GoInt)] : go._internal.math.big.Big_word.Word);
{
                    var __tmp__ = go._internal.math.big.Big__mulww._mulWW(_d, _d);
                    _z[(((2 : go.GoInt) * _i : go.GoInt) + (1 : go.GoInt) : go.GoInt)] = @:tmpset0 __tmp__._0;
                    _z[((2 : go.GoInt) * _i : go.GoInt)] = @:tmpset0 __tmp__._1;
                };
_t[((2 : go.GoInt) * _i : go.GoInt)] = go._internal.math.big.Big__addmulvvw._addMulVVW((_t.__slice__(_i, ((2 : go.GoInt) * _i : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat), (_x.__slice__((0 : go.GoInt), _i) : go._internal.math.big.Big_t_nat.T_nat), _d);
                _i++;
            };
        };
        _t[(((2 : go.GoInt) * _n : go.GoInt) - (1 : go.GoInt) : go.GoInt)] = go._internal.math.big.Big__shlvu._shlVU((_t.__slice__((1 : go.GoInt), (((2 : go.GoInt) * _n : go.GoInt) - (1 : go.GoInt) : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat), (_t.__slice__((1 : go.GoInt), (((2 : go.GoInt) * _n : go.GoInt) - (1 : go.GoInt) : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat), (1u32 : go.GoUInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L517"
        go._internal.math.big.Big__addvv._addVV(_z, _z, _t);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L518"
        go._internal.math.big.Big__putnat._putNat(_tp);
    }
