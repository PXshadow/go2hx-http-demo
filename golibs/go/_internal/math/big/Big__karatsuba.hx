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
function _karatsuba(_z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat):Void {
        var _n = (_y.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L279"
        if ((((_n & (1 : go.GoInt) : go.GoInt) != ((0 : go.GoInt)) || (_n < go._internal.math.big.Big__karatsubathreshold._karatsubaThreshold : Bool) : Bool) || (_n < (2 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L280"
            go._internal.math.big.Big__basicmul._basicMul(_z, _x, _y);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L281"
            return;
        };
        var _n2 = (_n >> (1i64 : go.GoUInt64) : go.GoInt);
        var __tv0 = (_x.__slice__(_n2) : go._internal.math.big.Big_t_nat.T_nat), __tv1 = (_x.__slice__((0 : go.GoInt), _n2) : go._internal.math.big.Big_t_nat.T_nat);
var _x0 = __tv1, _x1 = __tv0;
        var __tv0 = (_y.__slice__(_n2) : go._internal.math.big.Big_t_nat.T_nat), __tv1 = (_y.__slice__((0 : go.GoInt), _n2) : go._internal.math.big.Big_t_nat.T_nat);
var _y0 = __tv1, _y1 = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L323"
        go._internal.math.big.Big__karatsuba._karatsuba(_z, _x0, _y0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L324"
        go._internal.math.big.Big__karatsuba._karatsuba((_z.__slice__(_n) : go._internal.math.big.Big_t_nat.T_nat), _x1, _y1);
        var _s = (1 : go.GoInt);
        var _xd = (_z.__slice__(((2 : go.GoInt) * _n : go.GoInt), (((2 : go.GoInt) * _n : go.GoInt) + _n2 : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L329"
        if (go._internal.math.big.Big__subvv._subVV(_xd, _x1, _x0) != ((0u32 : go._internal.math.big.Big_word.Word))) {
            _s = -_s;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L331"
            go._internal.math.big.Big__subvv._subVV(_xd, _x0, _x1);
        };
        var _yd = (_z.__slice__((((2 : go.GoInt) * _n : go.GoInt) + _n2 : go.GoInt), ((3 : go.GoInt) * _n : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L336"
        if (go._internal.math.big.Big__subvv._subVV(_yd, _y0, _y1) != ((0u32 : go._internal.math.big.Big_word.Word))) {
            _s = -_s;
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L338"
            go._internal.math.big.Big__subvv._subVV(_yd, _y1, _y0);
        };
        var _p = (_z.__slice__((_n * (3 : go.GoInt) : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L344"
        go._internal.math.big.Big__karatsuba._karatsuba(_p, _xd, _yd);
        var _r = (_z.__slice__((_n * (4 : go.GoInt) : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L349"
        _r.__copyTo__((_z.__slice__(0, (_n * (2 : go.GoInt) : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L359"
        go._internal.math.big.Big__karatsubaadd._karatsubaAdd((_z.__slice__(_n2) : go._internal.math.big.Big_t_nat.T_nat), _r, _n);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L360"
        go._internal.math.big.Big__karatsubaadd._karatsubaAdd((_z.__slice__(_n2) : go._internal.math.big.Big_t_nat.T_nat), (_r.__slice__(_n) : go._internal.math.big.Big_t_nat.T_nat), _n);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L361"
        if ((_s > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L362"
            go._internal.math.big.Big__karatsubaadd._karatsubaAdd((_z.__slice__(_n2) : go._internal.math.big.Big_t_nat.T_nat), _p, _n);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L364"
            go._internal.math.big.Big__karatsubasub._karatsubaSub((_z.__slice__(_n2) : go._internal.math.big.Big_t_nat.T_nat), _p, _n);
        };
    }
