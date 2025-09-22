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
function _karatsubaSqr(_z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat):Void {
        var _n = (_x.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L529"
        if ((((_n & (1 : go.GoInt) : go.GoInt) != ((0 : go.GoInt)) || (_n < go._internal.math.big.Big__karatsubasqrthreshold._karatsubaSqrThreshold : Bool) : Bool) || (_n < (2 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L530"
            go._internal.math.big.Big__basicsqr._basicSqr((_z.__slice__(0, ((2 : go.GoInt) * _n : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat), _x);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L531"
            return;
        };
        var _n2 = (_n >> (1i64 : go.GoUInt64) : go.GoInt);
        var __tv0 = (_x.__slice__(_n2) : go._internal.math.big.Big_t_nat.T_nat), __tv1 = (_x.__slice__((0 : go.GoInt), _n2) : go._internal.math.big.Big_t_nat.T_nat);
var _x0 = __tv1, _x1 = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L537"
        go._internal.math.big.Big__karatsubasqr._karatsubaSqr(_z, _x0);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L538"
        go._internal.math.big.Big__karatsubasqr._karatsubaSqr((_z.__slice__(_n) : go._internal.math.big.Big_t_nat.T_nat), _x1);
        var _xd = (_z.__slice__(((2 : go.GoInt) * _n : go.GoInt), (((2 : go.GoInt) * _n : go.GoInt) + _n2 : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L542"
        if (go._internal.math.big.Big__subvv._subVV(_xd, _x1, _x0) != ((0u32 : go._internal.math.big.Big_word.Word))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L543"
            go._internal.math.big.Big__subvv._subVV(_xd, _x0, _x1);
        };
        var _p = (_z.__slice__((_n * (3 : go.GoInt) : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L547"
        go._internal.math.big.Big__karatsubasqr._karatsubaSqr(_p, _xd);
        var _r = (_z.__slice__((_n * (4 : go.GoInt) : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L550"
        _r.__copyTo__((_z.__slice__(0, (_n * (2 : go.GoInt) : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L552"
        go._internal.math.big.Big__karatsubaadd._karatsubaAdd((_z.__slice__(_n2) : go._internal.math.big.Big_t_nat.T_nat), _r, _n);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L553"
        go._internal.math.big.Big__karatsubaadd._karatsubaAdd((_z.__slice__(_n2) : go._internal.math.big.Big_t_nat.T_nat), (_r.__slice__(_n) : go._internal.math.big.Big_t_nat.T_nat), _n);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L554"
        go._internal.math.big.Big__karatsubasub._karatsubaSub((_z.__slice__(_n2) : go._internal.math.big.Big_t_nat.T_nat), _p, _n);
    }
