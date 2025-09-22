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
@:keep @:allow(go._internal.math.big.Big.T_nat_asInterface) class T_nat_static_extension {
    @:keep
    @:tdfield
    static public function _probablyPrimeLucas( _n:go._internal.math.big.Big_t_nat.T_nat):Bool {
        @:recv var _n:go._internal.math.big.Big_t_nat.T_nat = _n;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L152"
        if (((_n.length == (0 : go.GoInt)) || (_n._cmp(go._internal.math.big.Big__natone._natOne) == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L153"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L157"
        if ((_n[(0 : go.GoInt)] & (1u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) == ((0u32 : go._internal.math.big.Big_word.Word))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L158"
            return _n._cmp(go._internal.math.big.Big__nattwo._natTwo) == ((0 : go.GoInt));
        };
        var _p = ((3u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
        var _d = (new go.Slice<go._internal.math.big.Big_word.Word>(1, 1, ...[(1u32 : go._internal.math.big.Big_word.Word)]).__setNumber32__() : go._internal.math.big.Big_t_nat.T_nat);
        var _t1 = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat) : go._internal.math.big.Big_t_nat.T_nat);
        var _intD = (go.Go.setRef(({ _abs : _d } : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
        var _intN = (go.Go.setRef(({ _abs : _n } : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L173"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L174"
            if ((_p > (10000u32 : go._internal.math.big.Big_word.Word) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L177"
                throw new go.AnyInterface((("math/big: internal error: cannot find (D/n) = -1 for " : go.GoString) + (_intN.string() : go.GoString).__copy__() : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
_d[(0 : go.GoInt)] = ((_p * _p : go._internal.math.big.Big_word.Word) - (4u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
var _j = (go._internal.math.big.Big_jacobi.jacobi(_intD, _intN) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L181"
            if (_j == ((-1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L182"
                break;
            };
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L184"
            if (_j == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L190"
                return ((_n.length == (1 : go.GoInt)) && (_n[(0 : go.GoInt)] == (_p + (2u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word)) : Bool);
            };
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L192"
            if (_p == ((40u32 : go._internal.math.big.Big_word.Word))) {
                _t1 = _t1._sqrt(_n);
                _t1 = _t1._sqr(_t1);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L198"
                if (_t1._cmp(_n) == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L199"
                    return false;
                };
            };
            _p++;
        };
        var _s = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._add(_n, go._internal.math.big.Big__natone._natOne) : go._internal.math.big.Big_t_nat.T_nat);
        var _r = (_s._trailingZeroBits() : go.GoInt);
        _s = _s._shr(_s, (_r : go.GoUInt));
        var _nm2 = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._sub(_n, go._internal.math.big.Big__nattwo._natTwo) : go._internal.math.big.Big_t_nat.T_nat);
        var _natP = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._setWord(_p) : go._internal.math.big.Big_t_nat.T_nat);
        var _vk = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._setWord((2u32 : go._internal.math.big.Big_word.Word)) : go._internal.math.big.Big_t_nat.T_nat);
        var _vk1 = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._setWord(_p) : go._internal.math.big.Big_t_nat.T_nat);
        var _t2 = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat) : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L253"
        {
            var _i = (_s._bitLen() : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L254"
                if (_s._bit((_i : go.GoUInt)) != ((0u32 : go.GoUInt))) {
                    _t1 = _t1._mul(_vk, _vk1);
                    _t1 = _t1._add(_t1, _n);
                    _t1 = _t1._sub(_t1, _natP);
                    {
                        var __tmp__ = _t2._div(_vk, _t1, _n);
                        _t2 = @:tmpset0 __tmp__._0;
                        _vk = @:tmpset0 __tmp__._1;
                    };
                    _t1 = _t1._sqr(_vk1);
                    _t1 = _t1._add(_t1, _nm2);
                    {
                        var __tmp__ = _t2._div(_vk1, _t1, _n);
                        _t2 = @:tmpset0 __tmp__._0;
                        _vk1 = @:tmpset0 __tmp__._1;
                    };
                } else {
                    _t1 = _t1._mul(_vk, _vk1);
                    _t1 = _t1._add(_t1, _n);
                    _t1 = _t1._sub(_t1, _natP);
                    {
                        var __tmp__ = _t2._div(_vk1, _t1, _n);
                        _t2 = @:tmpset0 __tmp__._0;
                        _vk1 = @:tmpset0 __tmp__._1;
                    };
                    _t1 = _t1._sqr(_vk);
                    _t1 = _t1._add(_t1, _nm2);
                    {
                        var __tmp__ = _t2._div(_vk, _t1, _n);
                        _t2 = @:tmpset0 __tmp__._0;
                        _vk = @:tmpset0 __tmp__._1;
                    };
                };
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L280"
        if (((_vk._cmp(go._internal.math.big.Big__nattwo._natTwo) == (0 : go.GoInt)) || (_vk._cmp(_nm2) == (0 : go.GoInt)) : Bool)) {
            var _t1 = (_t1._mul(_vk, _natP) : go._internal.math.big.Big_t_nat.T_nat);
            var _t2 = (_t2._shl(_vk1, (1u32 : go.GoUInt)) : go._internal.math.big.Big_t_nat.T_nat);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L290"
            if ((_t1._cmp(_t2) < (0 : go.GoInt) : Bool)) {
                {
                    final __tmp__0 = _t2;
                    final __tmp__1 = _t1;
                    _t1 = @:binopAssign __tmp__0;
                    _t2 = @:binopAssign __tmp__1;
                };
            };
            _t1 = _t1._sub(_t1, _t2);
            var _t3 = (_vk1 : go._internal.math.big.Big_t_nat.T_nat);
            _vk1 = null;
            _vk1;
            {
                var __tmp__ = _t2._div(_t3, _t1, _n);
                _t2 = @:tmpset0 __tmp__._0;
                _t3 = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L298"
            if ((_t3.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L299"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L304"
        {
            var _t = (0 : go.GoInt);
            while ((_t < (_r - (1 : go.GoInt) : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L305"
                if ((_vk.length) == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L306"
                    return true;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L310"
                if (((_vk.length == (1 : go.GoInt)) && (_vk[(0 : go.GoInt)] == (2u32 : go._internal.math.big.Big_word.Word)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L311"
                    return false;
                };
_t1 = _t1._sqr(_vk);
_t1 = _t1._sub(_t1, go._internal.math.big.Big__nattwo._natTwo);
{
                    var __tmp__ = _t2._div(_vk, _t1, _n);
                    _t2 = @:tmpset0 __tmp__._0;
                    _vk = @:tmpset0 __tmp__._1;
                };
                _t++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L319"
        return false;
    }
    @:keep
    @:tdfield
    static public function _probablyPrimeMillerRabin( _n:go._internal.math.big.Big_t_nat.T_nat, _reps:go.GoInt, _force2:Bool):Bool {
        @:recv var _n:go._internal.math.big.Big_t_nat.T_nat = _n;
        var _x_187:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
        var _nm3_166:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
        var _k_146:go.GoUInt = (0 : go.GoUInt);
        var _j_192:go.GoUInt = (0 : go.GoUInt);
        var _nm3Len_190:go.GoInt = (0 : go.GoInt);
        var _quotient_189:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
        var _y_188:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
        var _rand_186:go.Ref<go._internal.math.rand.Rand_rand.Rand> = (null : go.Ref<go._internal.math.rand.Rand_rand.Rand>);
        var _q_164:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
        var _nm1_145:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
        var nextRandomBreak = false;
        var _i_191:go.GoInt = (0 : go.GoInt);
        var _gotoNext = 0i64;
        _gotoNext == ((0i64 : go.GoInt));
        //"file:///#L0"
        while (_gotoNext != ((-1i64 : go.GoInt))) {
            //"file:///#L0"
            {
                final __value__ = _gotoNext;
                if (__value__ == (0i64)) {
                    _nm1_145 = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._sub(_n, go._internal.math.big.Big__natone._natOne);
                    _k_146 = _nm1_145._trailingZeroBits();
                    _q_164 = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._shr(_nm1_145, _k_146);
                    _nm3_166 = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._sub(_nm1_145, go._internal.math.big.Big__nattwo._natTwo);
                    _rand_186 = go._internal.math.rand.Rand_new_.new_(go._internal.math.rand.Rand_newsource.newSource((_n[(0 : go.GoInt)] : go.GoInt64)));
                    _nm3Len_190 = _nm3_166._bitLen();
                    _gotoNext = 5791842i64;
                } else if (__value__ == (5791842i64)) {
                    _gotoNext = 5791854i64;
                } else if (__value__ == (5791854i64)) {
                    _i_191 = (0 : go.GoInt);
                    nextRandomBreak = false;
                    _gotoNext = 5791855i64;
                } else if (__value__ == (5791855i64)) {
                    //"file:///#L0"
                    if (!nextRandomBreak && ((_i_191 < _reps : Bool))) {
                        _gotoNext = 5791881i64;
                    } else {
                        _gotoNext = 5792312i64;
                    };
                } else if (__value__ == (5791881i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L100"
                    if (((_i_191 == (_reps - (1 : go.GoInt) : go.GoInt)) && _force2 : Bool)) {
                        _gotoNext = 5791910i64;
                    } else {
                        _gotoNext = 5791942i64;
                    };
                } else if (__value__ == (5791910i64)) {
                    _x_187 = _x_187._set(go._internal.math.big.Big__nattwo._natTwo);
                    _gotoNext = 5792009i64;
                } else if (__value__ == (5791942i64)) {
                    _gotoNext = 5791942i64;
                    _x_187 = _x_187._random(_rand_186, _nm3_166, _nm3Len_190);
                    _x_187 = _x_187._add(_x_187, go._internal.math.big.Big__nattwo._natTwo);
                    0i64;
                    _gotoNext = 5792009i64;
                } else if (__value__ == (5792009i64)) {
                    _y_188 = _y_188._expNN(_x_187, _q_164, _n, false);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L107"
                    if (((_y_188._cmp(go._internal.math.big.Big__natone._natOne) == (0 : go.GoInt)) || (_y_188._cmp(_nm1_145) == (0 : go.GoInt)) : Bool)) {
                        _gotoNext = 5792080i64;
                    } else {
                        _gotoNext = 5792100i64;
                    };
                } else if (__value__ == (5792080i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L99"
                    _i_191++;
                    _gotoNext = 5791855i64;
                } else if (__value__ == (5792099i64)) {
                    _j_192 = (1u32 : go.GoUInt);
                    _gotoNext = 5792100i64;
                } else if (__value__ == (5792100i64)) {
                    _gotoNext = 5792099i64;
                    //"file:///#L0"
                    if ((_j_192 < _k_146 : Bool)) {
                        _gotoNext = 5792129i64;
                    } else {
                        _gotoNext = 5792294i64;
                    };
                } else if (__value__ == (5792125i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L110"
                    _j_192++;
                    _gotoNext = 5792100i64;
                } else if (__value__ == (5792129i64)) {
                    _y_188 = _y_188._sqr(_y_188);
                    {
                        var __tmp__ = _quotient_189._div(_y_188, _y_188, _n);
                        _quotient_189 = @:tmpset0 __tmp__._0;
                        _y_188 = @:tmpset0 __tmp__._1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L113"
                    if (_y_188._cmp(_nm1_145) == ((0 : go.GoInt))) {
                        _gotoNext = 5792208i64;
                    } else {
                        _gotoNext = 5792242i64;
                    };
                } else if (__value__ == (5792208i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L99"
                    _i_191++;
                    _gotoNext = 5791855i64;
                } else if (__value__ == (5792242i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L116"
                    if (_y_188._cmp(go._internal.math.big.Big__natone._natOne) == ((0 : go.GoInt))) {
                        _gotoNext = 5792264i64;
                    } else {
                        _gotoNext = 5792125i64;
                    };
                } else if (__value__ == (5792264i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L117"
                    return false;
                    _gotoNext = 5792125i64;
                } else if (__value__ == (5792294i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L120"
                    return false;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L99"
                    _i_191++;
                    _gotoNext = 5791855i64;
                } else if (__value__ == (5792312i64)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/prime.go#L123"
                    return true;
                    _gotoNext = -1i64;
                };
            };
        };
        //"file:///#L0"
        throw ("unreachable goto control flow" : go.GoString);
    }
    @:keep
    @:tdfield
    static public function _divRecursiveStep( _z:go._internal.math.big.Big_t_nat.T_nat, _u:go._internal.math.big.Big_t_nat.T_nat, _v:go._internal.math.big.Big_t_nat.T_nat, _depth:go.GoInt, _tmp:go.Ref<go._internal.math.big.Big_t_nat.T_nat>, _temps:go.Slice<go.Ref<go._internal.math.big.Big_t_nat.T_nat>>):Void {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        _u = _u._norm();
        _v = _v._norm();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L760"
        if ((_u.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L761"
            _z._clear();
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L762"
            return;
        };
        var _n = (_v.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L767"
        if ((_n < (100 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L768"
            _z._divBasic(_u, _v);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L769"
            return;
        };
        var _m = ((_u.length) - _n : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L774"
        if ((_m < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L775"
            return;
        };
        var b = (_n / (2 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L787"
        if (({
            final value = _temps[(_depth : go.GoInt)];
            (value == null || (value : Dynamic).__nil__);
        })) {
            _temps[(_depth : go.GoInt)] = go._internal.math.big.Big__getnat._getNat(_n);
        } else {
            @:_1 (_temps[(_depth : go.GoInt)] : go._internal.math.big.Big_t_nat.T_nat).__setData__((@:checkr _temps[(_depth : go.GoInt)] ?? throw "null pointer dereference")._make((b + (1 : go.GoInt) : go.GoInt)));
        };
        var _j = (_m : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L800"
        while ((_j > b : Bool)) {
            var _s = ((b - (1 : go.GoInt) : go.GoInt) : go.GoInt);
            var _uu = (_u.__slice__((_j - b : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
            var _qhat = (_temps[(_depth : go.GoInt)] : go._internal.math.big.Big_t_nat.T_nat);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L819"
            _qhat._clear();
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L820"
            _qhat._divRecursiveStep((_uu.__slice__(_s, (b + _n : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat), (_v.__slice__(_s) : go._internal.math.big.Big_t_nat.T_nat), (_depth + (1 : go.GoInt) : go.GoInt), _tmp, _temps);
            _qhat = _qhat._norm();
            var _qhatv = ((@:checkr _tmp ?? throw "null pointer dereference")._make(((3 : go.GoInt) * _n : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L836"
            _qhatv._clear();
            _qhatv = _qhatv._mul(_qhat, (_v.__slice__(0, _s) : go._internal.math.big.Big_t_nat.T_nat));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L838"
            {
                var _i = (0 : go.GoInt);
                while ((_i < (2 : go.GoInt) : Bool)) {
                    var _e = (_qhatv._cmp(_uu._norm()) : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L840"
                    if ((_e <= (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L841"
                        break;
                    };
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L843"
                    go._internal.math.big.Big__subvw._subVW(_qhat, _qhat, (1u32 : go._internal.math.big.Big_word.Word));
var _c = (go._internal.math.big.Big__subvv._subVV((_qhatv.__slice__(0, _s) : go._internal.math.big.Big_t_nat.T_nat), (_qhatv.__slice__(0, _s) : go._internal.math.big.Big_t_nat.T_nat), (_v.__slice__(0, _s) : go._internal.math.big.Big_t_nat.T_nat)) : go._internal.math.big.Big_word.Word);
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L845"
                    if (((_qhatv.length) > _s : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L846"
                        go._internal.math.big.Big__subvw._subVW((_qhatv.__slice__(_s) : go._internal.math.big.Big_t_nat.T_nat), (_qhatv.__slice__(_s) : go._internal.math.big.Big_t_nat.T_nat), _c);
                    };
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L848"
                    go._internal.math.big.Big__addat._addAt((_uu.__slice__(_s) : go._internal.math.big.Big_t_nat.T_nat), (_v.__slice__(_s) : go._internal.math.big.Big_t_nat.T_nat), (0 : go.GoInt));
                    _i++;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L850"
            if ((_qhatv._cmp(_uu._norm()) > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L851"
                throw new go.AnyInterface(("impossible" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
            var _c = (go._internal.math.big.Big__subvv._subVV((_uu.__slice__(0, (_qhatv.length)) : go._internal.math.big.Big_t_nat.T_nat), (_uu.__slice__(0, (_qhatv.length)) : go._internal.math.big.Big_t_nat.T_nat), _qhatv) : go._internal.math.big.Big_word.Word);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L854"
            if ((_c > (0u32 : go._internal.math.big.Big_word.Word) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L855"
                go._internal.math.big.Big__subvw._subVW((_uu.__slice__((_qhatv.length)) : go._internal.math.big.Big_t_nat.T_nat), (_uu.__slice__((_qhatv.length)) : go._internal.math.big.Big_t_nat.T_nat), _c);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L857"
            go._internal.math.big.Big__addat._addAt(_z, _qhat, (_j - b : go.GoInt));
            _j = (_j - (b) : go.GoInt);
        };
        var _s = (b - (1 : go.GoInt) : go.GoInt);
        var _qhat = (_temps[(_depth : go.GoInt)] : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L867"
        _qhat._clear();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L868"
        _qhat._divRecursiveStep((_u.__slice__(_s) : go._internal.math.big.Big_t_nat.T_nat)._norm(), (_v.__slice__(_s) : go._internal.math.big.Big_t_nat.T_nat), (_depth + (1 : go.GoInt) : go.GoInt), _tmp, _temps);
        _qhat = _qhat._norm();
        var _qhatv = ((@:checkr _tmp ?? throw "null pointer dereference")._make(((3 : go.GoInt) * _n : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L871"
        _qhatv._clear();
        _qhatv = _qhatv._mul(_qhat, (_v.__slice__(0, _s) : go._internal.math.big.Big_t_nat.T_nat));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L874"
        {
            var _i = (0 : go.GoInt);
            while ((_i < (2 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L875"
                {
                    var _e = (_qhatv._cmp(_u._norm()) : go.GoInt);
                    if ((_e > (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L876"
                        go._internal.math.big.Big__subvw._subVW(_qhat, _qhat, (1u32 : go._internal.math.big.Big_word.Word));
                        var _c = (go._internal.math.big.Big__subvv._subVV((_qhatv.__slice__(0, _s) : go._internal.math.big.Big_t_nat.T_nat), (_qhatv.__slice__(0, _s) : go._internal.math.big.Big_t_nat.T_nat), (_v.__slice__(0, _s) : go._internal.math.big.Big_t_nat.T_nat)) : go._internal.math.big.Big_word.Word);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L878"
                        if (((_qhatv.length) > _s : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L879"
                            go._internal.math.big.Big__subvw._subVW((_qhatv.__slice__(_s) : go._internal.math.big.Big_t_nat.T_nat), (_qhatv.__slice__(_s) : go._internal.math.big.Big_t_nat.T_nat), _c);
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L881"
                        go._internal.math.big.Big__addat._addAt((_u.__slice__(_s) : go._internal.math.big.Big_t_nat.T_nat), (_v.__slice__(_s) : go._internal.math.big.Big_t_nat.T_nat), (0 : go.GoInt));
                    };
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L884"
        if ((_qhatv._cmp(_u._norm()) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L885"
            throw new go.AnyInterface(("impossible" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _c = (go._internal.math.big.Big__subvv._subVV((_u.__slice__((0 : go.GoInt), (_qhatv.length)) : go._internal.math.big.Big_t_nat.T_nat), (_u.__slice__((0 : go.GoInt), (_qhatv.length)) : go._internal.math.big.Big_t_nat.T_nat), _qhatv) : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L888"
        if ((_c > (0u32 : go._internal.math.big.Big_word.Word) : Bool)) {
            _c = go._internal.math.big.Big__subvw._subVW((_u.__slice__((_qhatv.length)) : go._internal.math.big.Big_t_nat.T_nat), (_u.__slice__((_qhatv.length)) : go._internal.math.big.Big_t_nat.T_nat), _c);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L891"
        if ((_c > (0u32 : go._internal.math.big.Big_word.Word) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L892"
            throw new go.AnyInterface(("impossible" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L896"
        go._internal.math.big.Big__addat._addAt(_z, _qhat._norm(), (0 : go.GoInt));
    }
    @:keep
    @:tdfield
    static public function _divRecursive( _z:go._internal.math.big.Big_t_nat.T_nat, _u:go._internal.math.big.Big_t_nat.T_nat, _v:go._internal.math.big.Big_t_nat.T_nat):Void {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        var _recDepth = ((2 : go.GoInt) * go._internal.math.bits.Bits_len.len((_v.length : go.GoUInt)) : go.GoInt);
        var _tmp = go._internal.math.big.Big__getnat._getNat(((3 : go.GoInt) * (_v.length) : go.GoInt));
        var _temps = (new go.Slice<go.Ref<go._internal.math.big.Big_t_nat.T_nat>>((_recDepth : go.GoInt).toBasic(), 0) : go.Slice<go.Ref<go._internal.math.big.Big_t_nat.T_nat>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L737"
        _z._clear();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L738"
        _z._divRecursiveStep(_u, _v, (0 : go.GoInt), _tmp, _temps);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L741"
        if (_temps != null) for (__7 => _n in _temps) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L742"
            if (({
                final value = _n;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L743"
                go._internal.math.big.Big__putnat._putNat(_n);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L746"
        go._internal.math.big.Big__putnat._putNat(_tmp);
    }
    @:keep
    @:tdfield
    static public function _divBasic( _q:go._internal.math.big.Big_t_nat.T_nat, _u:go._internal.math.big.Big_t_nat.T_nat, _v:go._internal.math.big.Big_t_nat.T_nat):Void {
        @:recv var _q:go._internal.math.big.Big_t_nat.T_nat = _q;
        var _n = (_v.length : go.GoInt);
        var _m = ((_u.length) - _n : go.GoInt);
        var _qhatvp = go._internal.math.big.Big__getnat._getNat((_n + (1 : go.GoInt) : go.GoInt));
        var _qhatv = (_qhatvp : go._internal.math.big.Big_t_nat.T_nat);
        var _vn1 = (_v[(_n - (1 : go.GoInt) : go.GoInt)] : go._internal.math.big.Big_word.Word);
        var _rec = (go._internal.math.big.Big__reciprocalword._reciprocalWord(_vn1) : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L646"
        {
            var _j = (_m : go.GoInt);
            while ((_j >= (0 : go.GoInt) : Bool)) {
                var _qhat = ((-1u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
var _ujn:go._internal.math.big.Big_word.Word = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word);
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L651"
                if (((_j + _n : go.GoInt) < (_u.length) : Bool)) {
                    _ujn = _u[(_j + _n : go.GoInt)];
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L658"
                if (_ujn != (_vn1)) {
                    var _rhat:go._internal.math.big.Big_word.Word = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word);
                    {
                        var __tmp__ = go._internal.math.big.Big__divww._divWW(_ujn, _u[((_j + _n : go.GoInt) - (1 : go.GoInt) : go.GoInt)], _vn1, _rec);
                        _qhat = @:tmpset0 __tmp__._0;
                        _rhat = @:tmpset0 __tmp__._1;
                    };
                    var _vn2 = (_v[(_n - (2 : go.GoInt) : go.GoInt)] : go._internal.math.big.Big_word.Word);
                    var __tmp__ = go._internal.math.big.Big__mulww._mulWW(_qhat, _vn2), _x1:go._internal.math.big.Big_word.Word = __tmp__._0, _x2:go._internal.math.big.Big_word.Word = __tmp__._1;
                    var _ujn2 = (_u[((_j + _n : go.GoInt) - (2 : go.GoInt) : go.GoInt)] : go._internal.math.big.Big_word.Word);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L666"
                    while (go._internal.math.big.Big__greaterthan._greaterThan(_x1, _x2, _rhat, _ujn2)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L667"
                        _qhat--;
                        var _prevRhat = (_rhat : go._internal.math.big.Big_word.Word);
                        _rhat = (_rhat + (_vn1) : go._internal.math.big.Big_word.Word);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L672"
                        if ((_rhat < _prevRhat : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L673"
                            break;
                        };
                        {
                            var __tmp__ = go._internal.math.big.Big__mulww._mulWW(_qhat, _vn2);
                            _x1 = @:tmpset0 __tmp__._0;
                            _x2 = @:tmpset0 __tmp__._1;
                        };
                    };
                };
_qhatv[(_n : go.GoInt)] = go._internal.math.big.Big__muladdvww._mulAddVWW((_qhatv.__slice__((0 : go.GoInt), _n) : go._internal.math.big.Big_t_nat.T_nat), _v, _qhat, (0u32 : go._internal.math.big.Big_word.Word));
var _qhl = (_qhatv.length : go.GoInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L684"
                if ((((_j + _qhl : go.GoInt) > (_u.length) : Bool) && (_qhatv[(_n : go.GoInt)] == (0u32 : go._internal.math.big.Big_word.Word)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L685"
                    _qhl--;
                };
var _c = (go._internal.math.big.Big__subvv._subVV((_u.__slice__(_j, (_j + _qhl : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat), (_u.__slice__(_j) : go._internal.math.big.Big_t_nat.T_nat), _qhatv) : go._internal.math.big.Big_word.Word);
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L692"
                if (_c != ((0u32 : go._internal.math.big.Big_word.Word))) {
                    var _c = (go._internal.math.big.Big__addvv._addVV((_u.__slice__(_j, (_j + _n : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat), (_u.__slice__(_j) : go._internal.math.big.Big_t_nat.T_nat), _v) : go._internal.math.big.Big_word.Word);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L696"
                    if ((_n < _qhl : Bool)) {
                        _u[(_j + _n : go.GoInt)] = (_u[(_j + _n : go.GoInt)] + (_c) : go._internal.math.big.Big_word.Word);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L699"
                    _qhat--;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L704"
                if (((_j == (_m) && _m == ((_q.length)) : Bool) && (_qhat == (0u32 : go._internal.math.big.Big_word.Word)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L705"
                    {
                        _j--;
                        continue;
                    };
                };
_q[(_j : go.GoInt)] = _qhat;
                _j--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L710"
        go._internal.math.big.Big__putnat._putNat(_qhatvp);
    }
    @:keep
    @:tdfield
    static public function _divLarge( _z:go._internal.math.big.Big_t_nat.T_nat, _u:go._internal.math.big.Big_t_nat.T_nat, _uIn:go._internal.math.big.Big_t_nat.T_nat, _vIn:go._internal.math.big.Big_t_nat.T_nat):{ var _0 : go._internal.math.big.Big_t_nat.T_nat; var _1 : go._internal.math.big.Big_t_nat.T_nat; } {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        var _q = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat), _r = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
        var _n = (_vIn.length : go.GoInt);
        var _m = ((_uIn.length) - _n : go.GoInt);
        var _shift = (go._internal.math.big.Big__nlz._nlz(_vIn[(_n - (1 : go.GoInt) : go.GoInt)]) : go.GoUInt);
        var _vp = go._internal.math.big.Big__getnat._getNat(_n);
        var _v = (_vp : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L603"
        go._internal.math.big.Big__shlvu._shlVU(_v, _vIn, _shift);
        _u = _u._make(((_uIn.length) + (1 : go.GoInt) : go.GoInt));
        _u[(_uIn.length : go.GoInt)] = go._internal.math.big.Big__shlvu._shlVU((_u.__slice__((0 : go.GoInt), (_uIn.length)) : go._internal.math.big.Big_t_nat.T_nat), _uIn, _shift);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L609"
        if (go._internal.math.big.Big__alias._alias(_z, _u)) {
            _z = null;
        };
        _q = _z._make((_m + (1 : go.GoInt) : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L615"
        if ((_n < (100 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L616"
            _q._divBasic(_u, _v);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L618"
            _q._divRecursive(_u, _v);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L620"
        go._internal.math.big.Big__putnat._putNat(_vp);
        _q = _q._norm();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L625"
        go._internal.math.big.Big__shrvu._shrVU(_u, _u, _shift);
        _r = _u._norm();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L628"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.math.big.Big_t_nat.T_nat; var _1 : go._internal.math.big.Big_t_nat.T_nat; } = { _0 : _q, _1 : _r };
            _q = __tmp__._0;
            _r = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _modW( _x:go._internal.math.big.Big_t_nat.T_nat, _d:go._internal.math.big.Big_word.Word):go._internal.math.big.Big_word.Word {
        @:recv var _x:go._internal.math.big.Big_t_nat.T_nat = _x;
        var _r = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word);
        var _q:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
        _q = _q._make((_x.length));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L569"
        return _r = go._internal.math.big.Big__divwvw._divWVW(_q, (0u32 : go._internal.math.big.Big_word.Word), _x, _d);
    }
    @:keep
    @:tdfield
    static public function _divW( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_word.Word):{ var _0 : go._internal.math.big.Big_t_nat.T_nat; var _1 : go._internal.math.big.Big_word.Word; } {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        var _q = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat), _r = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word);
        var _m = (_x.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L547"
        if (_y == ((0u32 : go._internal.math.big.Big_word.Word))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L549"
            throw new go.AnyInterface(("division by zero" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        } else if (_y == ((1u32 : go._internal.math.big.Big_word.Word))) {
            _q = _z._set(_x);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L552"
            return { _0 : _q, _1 : _r };
        } else if (_m == ((0 : go.GoInt))) {
            _q = (_z.__slice__(0, (0 : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L555"
            return { _0 : _q, _1 : _r };
        };
        _z = _z._make(_m);
        _r = go._internal.math.big.Big__divwvw._divWVW(_z, (0u32 : go._internal.math.big.Big_word.Word), _x, _y);
        _q = _z._norm();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L561"
        return { _0 : _q, _1 : _r };
    }
    @:keep
    @:tdfield
    static public function _div( _z:go._internal.math.big.Big_t_nat.T_nat, _z2:go._internal.math.big.Big_t_nat.T_nat, _u:go._internal.math.big.Big_t_nat.T_nat, _v:go._internal.math.big.Big_t_nat.T_nat):{ var _0 : go._internal.math.big.Big_t_nat.T_nat; var _1 : go._internal.math.big.Big_t_nat.T_nat; } {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        var _q = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat), _r = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L519"
        if ((_v.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L520"
            throw new go.AnyInterface(("division by zero" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L523"
        if ((_u._cmp(_v) < (0 : go.GoInt) : Bool)) {
            _q = (_z.__slice__(0, (0 : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
            _r = _z2._set(_u);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L526"
            return { _0 : _q, _1 : _r };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L529"
        if ((_v.length) == ((1 : go.GoInt))) {
            var _r2:go._internal.math.big.Big_word.Word = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word);
            {
                var __tmp__ = _z._divW(_u, _v[(0 : go.GoInt)]);
                _q = @:tmpset0 __tmp__._0;
                _r2 = @:tmpset0 __tmp__._1;
            };
            _r = _z2._setWord(_r2);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L535"
            return { _0 : _q, _1 : _r };
        };
        {
            var __tmp__ = _z._divLarge(_z2, _u, _v);
            _q = @:tmpset0 __tmp__._0;
            _r = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L539"
        return { _0 : _q, _1 : _r };
    }
    @:keep
    @:tdfield
    static public function _rem( _z:go._internal.math.big.Big_t_nat.T_nat, _u:go._internal.math.big.Big_t_nat.T_nat, _v:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        var _r = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L506"
        if (go._internal.math.big.Big__alias._alias(_z, _u)) {
            _z = null;
        };
        var _qp = go._internal.math.big.Big__getnat._getNat((0 : go.GoInt));
        var __tmp__ = (@:checkr _qp ?? throw "null pointer dereference")._div(_z, _u, _v), _q:go._internal.math.big.Big_t_nat.T_nat = __tmp__._0, _r:go._internal.math.big.Big_t_nat.T_nat = __tmp__._1;
        @:_1 (_qp : go._internal.math.big.Big_t_nat.T_nat).__setData__(_q);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L512"
        go._internal.math.big.Big__putnat._putNat(_qp);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natdiv.go#L513"
        return _r;
    }
    @:keep
    @:tdfield
    static public function _expWW( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_word.Word, _y:go._internal.math.big.Big_word.Word):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L455"
        return _z._expNN((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._setWord(_x), (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._setWord(_y), null, false);
    }
    @:keep
    @:tdfield
    static public function _convertWords( _q:go._internal.math.big.Big_t_nat.T_nat, _s:go.Slice<go.GoUInt8>, _b:go._internal.math.big.Big_word.Word, _ndigits:go.GoInt, _bb:go._internal.math.big.Big_word.Word, _table:go.Slice<go._internal.math.big.Big_t_divisor.T_divisor>):Void {
        @:recv var _q:go._internal.math.big.Big_t_nat.T_nat = _q;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L370"
        if (_table != null) {
            var _r:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
            var _index = ((_table.length) - (1 : go.GoInt) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L374"
            while (((_q.length) > go._internal.math.big.Big__leafsize._leafSize : Bool)) {
                var _maxLength = (_q._bitLen() : go.GoInt);
                var _minLength = (_maxLength >> (1i64 : go.GoUInt64) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L378"
                while (((_index > (0 : go.GoInt) : Bool) && (_table[(_index - (1 : go.GoInt) : go.GoInt)]._nbits > _minLength : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L379"
                    _index--;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L381"
                if (((_table[(_index : go.GoInt)]._nbits >= _maxLength : Bool) && (_table[(_index : go.GoInt)]._bbb._cmp(_q) >= (0 : go.GoInt) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L382"
                    _index--;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L383"
                    if ((_index < (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L384"
                        throw new go.AnyInterface(("internal inconsistency" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                    };
                };
                {
                    var __tmp__ = _q._div(_r, _q, _table[(_index : go.GoInt)]._bbb);
                    _q = @:tmpset0 __tmp__._0;
                    _r = @:tmpset0 __tmp__._1;
                };
                var _h = ((_s.length) - _table[(_index : go.GoInt)]._ndigits : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L393"
                _r._convertWords((_s.__slice__(_h) : go.Slice<go.GoUInt8>), _b, _ndigits, _bb, (_table.__slice__((0 : go.GoInt), _index) : go.Slice<go._internal.math.big.Big_t_divisor.T_divisor>));
                _s = (_s.__slice__(0, _h) : go.Slice<go.GoUInt8>);
            };
        };
        var _i = (_s.length : go.GoInt);
        var _r:go._internal.math.big.Big_word.Word = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L401"
        if (_b == ((10u32 : go._internal.math.big.Big_word.Word))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L403"
            while (((_q.length) > (0 : go.GoInt) : Bool)) {
                {
                    var __tmp__ = _q._divW(_q, _bb);
                    _q = @:tmpset0 __tmp__._0;
                    _r = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L406"
                {
                    var _j = (0 : go.GoInt);
                    while (((_j < _ndigits : Bool) && (_i > (0 : go.GoInt) : Bool) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L407"
                        _i--;
var _t = (_r / (10u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
_s[(_i : go.GoInt)] = ((48 : go.GoUInt8) + ((_r - (_t * (10u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) : go.GoUInt8) : go.GoUInt8);
_r = _t;
                        _j++;
                    };
                };
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L417"
            while (((_q.length) > (0 : go.GoInt) : Bool)) {
                {
                    var __tmp__ = _q._divW(_q, _bb);
                    _q = @:tmpset0 __tmp__._0;
                    _r = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L420"
                {
                    var _j = (0 : go.GoInt);
                    while (((_j < _ndigits : Bool) && (_i > (0 : go.GoInt) : Bool) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L421"
                        _i--;
_s[(_i : go.GoInt)] = ("0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ" : go.GoString)[((_r % _b : go._internal.math.big.Big_word.Word) : go.GoInt)];
_r = (_r / (_b) : go._internal.math.big.Big_word.Word);
                        _j++;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L429"
        while ((_i > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L430"
            _i--;
            _s[(_i : go.GoInt)] = (48 : go.GoUInt8);
        };
    }
    @:keep
    @:tdfield
    static public function _itoa( _x:go._internal.math.big.Big_t_nat.T_nat, _neg:Bool, _base:go.GoInt):go.Slice<go.GoUInt8> {
        @:recv var _x:go._internal.math.big.Big_t_nat.T_nat = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L264"
        if (((_base < (2 : go.GoInt) : Bool) || (_base > (62 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L265"
            throw new go.AnyInterface(("invalid base" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L269"
        if ((_x.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L270"
            return ((("0" : go.GoString) : go.GoString) : go.Slice<go.GoUInt8>);
        };
        var _i = ((((_x._bitLen() : go.GoFloat64) / go._internal.math.Math_log2.log2((_base : go.GoFloat64)) : go.GoFloat64) : go.GoInt) + (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L276"
        if (_neg) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L277"
            _i++;
        };
        var _s = (new go.Slice<go.GoUInt8>((_i : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L282"
        {
            var _b = (_base : go._internal.math.big.Big_word.Word);
            if (_b == ((_b & -_b : go._internal.math.big.Big_word.Word))) {
                var _shift = (go._internal.math.bits.Bits_trailingzeros.trailingZeros((_b : go.GoUInt)) : go.GoUInt);
                var _mask = ((((1u32 : go._internal.math.big.Big_word.Word) << _shift : go._internal.math.big.Big_word.Word) - (1u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
                var _w = (_x[(0 : go.GoInt)] : go._internal.math.big.Big_word.Word);
                var _nbits = ((32u32 : go.GoUInt) : go.GoUInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L290"
                {
                    var _k = (1 : go.GoInt);
                    while ((_k < (_x.length) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L292"
                        while ((_nbits >= _shift : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L293"
                            _i--;
                            _s[(_i : go.GoInt)] = ("0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ" : go.GoString)[((_w & _mask : go._internal.math.big.Big_word.Word) : go.GoInt)];
                            _w = (_w >> (_shift) : go._internal.math.big.Big_word.Word);
                            _nbits = (_nbits - (_shift) : go.GoUInt);
                        };
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L300"
                        if (_nbits == ((0u32 : go.GoUInt))) {
                            _w = _x[(_k : go.GoInt)];
                            _nbits = (32u32 : go.GoUInt);
                        } else {
                            _w = (_w | ((_x[(_k : go.GoInt)] << _nbits : go._internal.math.big.Big_word.Word)) : go._internal.math.big.Big_word.Word);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L307"
                            _i--;
                            _s[(_i : go.GoInt)] = ("0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ" : go.GoString)[((_w & _mask : go._internal.math.big.Big_word.Word) : go.GoInt)];
                            _w = (_x[(_k : go.GoInt)] >> ((_shift - _nbits : go.GoUInt)) : go._internal.math.big.Big_word.Word);
                            _nbits = ((32u32 : go.GoUInt) - ((_shift - _nbits : go.GoUInt)) : go.GoUInt);
                        };
                        _k++;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L317"
                while (_w != ((0u32 : go._internal.math.big.Big_word.Word))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L318"
                    _i--;
                    _s[(_i : go.GoInt)] = ("0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ" : go.GoString)[((_w & _mask : go._internal.math.big.Big_word.Word) : go.GoInt)];
                    _w = (_w >> (_shift) : go._internal.math.big.Big_word.Word);
                };
            } else {
                var __tmp__ = go._internal.math.big.Big__maxpow._maxPow(_b), _bb:go._internal.math.big.Big_word.Word = __tmp__._0, _ndigits:go.GoInt = __tmp__._1;
                var _table = go._internal.math.big.Big__divisors._divisors((_x.length), _b, _ndigits, _bb);
                var _q = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._set(_x) : go._internal.math.big.Big_t_nat.T_nat);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L334"
                _q._convertWords(_s, _b, _ndigits, _bb, _table);
                _i = (0 : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L340"
                while (_s[(_i : go.GoInt)] == ((48 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L341"
                    _i++;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L345"
        if (_neg) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L346"
            _i--;
            _s[(_i : go.GoInt)] = (45 : go.GoUInt8);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L350"
        return (_s.__slice__(_i) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function _utoa( _x:go._internal.math.big.Big_t_nat.T_nat, _base:go.GoInt):go.Slice<go.GoUInt8> {
        @:recv var _x:go._internal.math.big.Big_t_nat.T_nat = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L259"
        return _x._itoa(false, _base);
    }
    @:keep
    @:tdfield
    static public function _scan( _z:go._internal.math.big.Big_t_nat.T_nat, _r:go._internal.io.Io_bytescanner.ByteScanner, _base:go.GoInt, _fracOk:Bool):{ var _0 : go._internal.math.big.Big_t_nat.T_nat; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        var _res = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat), _b = (0 : go.GoInt), _count = (0 : go.GoInt), _err = (null : go.Error);
        var _baseOk = ((_base == ((0 : go.GoInt)) || ((!_fracOk && ((2 : go.GoInt) <= _base : Bool) : Bool) && (_base <= (62 : go.GoInt) : Bool) : Bool) : Bool) || (_fracOk && ((((_base == ((2 : go.GoInt)) || _base == ((8 : go.GoInt)) : Bool) || _base == ((10 : go.GoInt)) : Bool) || (_base == (16 : go.GoInt)) : Bool)) : Bool) : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L113"
        if (!_baseOk) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L114"
            throw new go.AnyInterface(go._internal.fmt.Fmt_sprintf.sprintf(("invalid number base %d" : go.GoString), new go.AnyInterface(_base, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind)))), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _prev = (46 : go.GoInt32);
        var _invalSep = (false : Bool);
        var __tmp__ = _r.readByte(), _ch:go.GoUInt8 = __tmp__._0, _err:go.Error = __tmp__._1;
        var __tv0 = (_base : go.GoInt), __tv1 = (0 : go.GoInt);
var _prefix = __tv1, _b = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L129"
        if (_base == ((0 : go.GoInt))) {
            _b = (10 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L132"
            if (((_err == null) && (_ch == (48 : go.GoUInt8)) : Bool)) {
                _prev = (48 : go.GoInt32);
                _count = (1 : go.GoInt);
                {
                    var __tmp__ = _r.readByte();
                    _ch = @:tmpset0 __tmp__._0;
                    _err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L136"
                if (_err == null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L138"
                    {
                        final __value__ = _ch;
                        if (__value__ == ((98 : go.GoUInt8)) || __value__ == ((66 : go.GoUInt8))) {
                            {
                                final __tmp__0 = (2 : go.GoInt);
                                final __tmp__1 = (98 : go.GoInt);
                                _b = @:binopAssign __tmp__0;
                                _prefix = @:binopAssign __tmp__1;
                            };
                        } else if (__value__ == ((111 : go.GoUInt8)) || __value__ == ((79 : go.GoUInt8))) {
                            {
                                final __tmp__0 = (8 : go.GoInt);
                                final __tmp__1 = (111 : go.GoInt);
                                _b = @:binopAssign __tmp__0;
                                _prefix = @:binopAssign __tmp__1;
                            };
                        } else if (__value__ == ((120 : go.GoUInt8)) || __value__ == ((88 : go.GoUInt8))) {
                            {
                                final __tmp__0 = (16 : go.GoInt);
                                final __tmp__1 = (120 : go.GoInt);
                                _b = @:binopAssign __tmp__0;
                                _prefix = @:binopAssign __tmp__1;
                            };
                        } else {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L146"
                            if (!_fracOk) {
                                {
                                    final __tmp__0 = (8 : go.GoInt);
                                    final __tmp__1 = (48 : go.GoInt);
                                    _b = @:binopAssign __tmp__0;
                                    _prefix = @:binopAssign __tmp__1;
                                };
                            };
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L150"
                    if (_prefix != ((0 : go.GoInt))) {
                        _count = (0 : go.GoInt);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L152"
                        if (_prefix != ((48 : go.GoInt))) {
                            {
                                var __tmp__ = _r.readByte();
                                _ch = @:tmpset0 __tmp__._0;
                                _err = @:tmpset0 __tmp__._1;
                            };
                        };
                    };
                };
            };
        };
        _z = (_z.__slice__(0, (0 : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
        var _b1 = (_b : go._internal.math.big.Big_word.Word);
        var __tmp__ = go._internal.math.big.Big__maxpow._maxPow(_b1), _bn:go._internal.math.big.Big_word.Word = __tmp__._0, _n:go.GoInt = __tmp__._1;
        var _di = ((0u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
        var _i = (0 : go.GoInt);
        var _dp = (-1 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L170"
        while (_err == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L171"
            if (((_ch == (46 : go.GoUInt8)) && _fracOk : Bool)) {
                _fracOk = false;
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L173"
                if (_prev == ((95 : go.GoInt32))) {
                    _invalSep = true;
                };
                _prev = (46 : go.GoInt32);
                _dp = _count;
            } else if (((_ch == (95 : go.GoUInt8)) && (_base == (0 : go.GoInt)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L179"
                if (_prev != ((48 : go.GoInt32))) {
                    _invalSep = true;
                };
                _prev = (95 : go.GoInt32);
            } else {
                var _d1:go._internal.math.big.Big_word.Word = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L186"
                if ((((48 : go.GoUInt8) <= _ch : Bool) && (_ch <= (57 : go.GoUInt8) : Bool) : Bool)) {
                    _d1 = ((_ch - (48 : go.GoUInt8) : go.GoUInt8) : go._internal.math.big.Big_word.Word);
                } else if ((((97 : go.GoUInt8) <= _ch : Bool) && (_ch <= (122 : go.GoUInt8) : Bool) : Bool)) {
                    _d1 = (((_ch - (97 : go.GoUInt8) : go.GoUInt8) + (10 : go.GoUInt8) : go.GoUInt8) : go._internal.math.big.Big_word.Word);
                } else if ((((65 : go.GoUInt8) <= _ch : Bool) && (_ch <= (90 : go.GoUInt8) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L192"
                    if ((_b <= (36 : go.GoInt) : Bool)) {
                        _d1 = (((_ch - (65 : go.GoUInt8) : go.GoUInt8) + (10 : go.GoUInt8) : go.GoUInt8) : go._internal.math.big.Big_word.Word);
                    } else {
                        _d1 = (((_ch - (65 : go.GoUInt8) : go.GoUInt8) + (36 : go.GoUInt8) : go.GoUInt8) : go._internal.math.big.Big_word.Word);
                    };
                } else {
                    _d1 = (63u32 : go._internal.math.big.Big_word.Word);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L200"
                if ((_d1 >= _b1 : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L201"
                    _r.unreadByte();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L202"
                    break;
                };
                _prev = (48 : go.GoInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L205"
                _count++;
                _di = ((_di * _b1 : go._internal.math.big.Big_word.Word) + _d1 : go._internal.math.big.Big_word.Word);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L209"
                _i++;
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L212"
                if (_i == (_n)) {
                    _z = _z._mulAddWW(_z, _bn, _di);
                    _di = (0u32 : go._internal.math.big.Big_word.Word);
                    _i = (0 : go.GoInt);
                };
            };
            {
                var __tmp__ = _r.readByte();
                _ch = @:tmpset0 __tmp__._0;
                _err = @:tmpset0 __tmp__._1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L222"
        if (({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == (({
            final __t__ = go._internal.io.Io_eof.eOF;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }))) {
            _err = (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L227"
        if (((_err == null) && ((_invalSep || (_prev == (95 : go.GoInt32)) : Bool)) : Bool)) {
            _err = go._internal.math.big.Big__errinvalsep._errInvalSep;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L231"
        if (_count == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L233"
            if (_prefix == ((48 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L236"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.math.big.Big_t_nat.T_nat; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } = { _0 : (_z.__slice__(0, (0 : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat), _1 : (10 : go.GoInt), _2 : (1 : go.GoInt), _3 : _err };
                    _res = __tmp__._0;
                    _b = __tmp__._1;
                    _count = __tmp__._2;
                    _err = __tmp__._3;
                    __tmp__;
                };
            };
            _err = go._internal.math.big.Big__errnodigits._errNoDigits;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L242"
        if ((_i > (0 : go.GoInt) : Bool)) {
            _z = _z._mulAddWW(_z, go._internal.math.big.Big__pow._pow(_b1, _i), _di);
        };
        _res = _z._norm();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L248"
        if ((_dp >= (0 : go.GoInt) : Bool)) {
            _count = (_dp - _count : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/natconv.go#L253"
        return { _0 : _res, _1 : _b, _2 : _count, _3 : _err };
    }
    @:keep
    @:tdfield
    static public function _subMod2N( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat, _n:go.GoUInt):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1400"
        if (((_x._bitLen() : go.GoUInt) > _n : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1401"
            if (go._internal.math.big.Big__alias._alias(_z, _x)) {
                _x = _x._trunc(_x, _n);
            } else {
                _x = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._trunc(_x, _n);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1408"
        if (((_y._bitLen() : go.GoUInt) > _n : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1409"
            if (go._internal.math.big.Big__alias._alias(_z, _y)) {
                _y = _y._trunc(_y, _n);
            } else {
                _y = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._trunc(_y, _n);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1416"
        if ((_x._cmp(_y) >= (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1417"
            return _z._sub(_x, _y);
        };
        _z = _z._sub(_y, _x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1421"
        while ((((_z.length : go.GoUInt) * (32u32 : go.GoUInt) : go.GoUInt) < _n : Bool)) {
            _z = (_z.__append__((0u32 : go._internal.math.big.Big_word.Word)) : go._internal.math.big.Big_t_nat.T_nat);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1424"
        if (_z != null) for (_i => _ in _z) {
            _z[(_i : go.GoInt)] = (-1 ^ _z[(_i : go.GoInt)]);
        };
        _z = _z._trunc(_z, _n);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1428"
        return _z._add(_z, go._internal.math.big.Big__natone._natOne);
    }
    @:keep
    @:tdfield
    static public function _sqrt( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1366"
        if ((_x._cmp(go._internal.math.big.Big__natone._natOne) <= (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1367"
            return _z._set(_x);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1369"
        if (go._internal.math.big.Big__alias._alias(_z, _x)) {
            _z = null;
        };
        var _z1:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat), _z2:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
        _z1 = _z;
        _z1 = _z1._setUint64((1i64 : go.GoUInt64));
        _z1 = _z1._shl(_z1, (((_x._bitLen() + (1 : go.GoInt) : go.GoInt) : go.GoUInt) / (2u32 : go.GoUInt) : go.GoUInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1382"
        {
            var _n = (0 : go.GoInt);
            while (true) {
                {
                    var __tmp__ = _z2._div(null, _x, _z1);
                    _z2 = @:tmpset0 __tmp__._0;
                };
_z2 = _z2._add(_z2, _z1);
_z2 = _z2._shr(_z2, (1u32 : go.GoUInt));
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1386"
                if ((_z2._cmp(_z1) >= (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1389"
                    if ((_n & (1 : go.GoInt) : go.GoInt) == ((0 : go.GoInt))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1390"
                        return _z1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1392"
                    return _z._set(_z1);
                };
{
                    final __tmp__0 = _z2;
                    final __tmp__1 = _z1;
                    _z1 = @:binopAssign __tmp__0;
                    _z2 = @:binopAssign __tmp__1;
                };
                _n++;
            };
        };
    }
    @:keep
    @:tdfield
    static public function _setBytes( _z:go._internal.math.big.Big_t_nat.T_nat, _buf:go.Slice<go.GoUInt8>):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        _z = _z._make((((((_buf.length) + (4 : go.GoInt) : go.GoInt) - (1 : go.GoInt) : go.GoInt)) / (4 : go.GoInt) : go.GoInt));
        var _i = (_buf.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1348"
        {
            var _k = (0 : go.GoInt);
            while ((_i >= (4 : go.GoInt) : Bool)) {
                _z[(_k : go.GoInt)] = go._internal.math.big.Big__bigendianword._bigEndianWord((_buf.__slice__((_i - (4 : go.GoInt) : go.GoInt), _i) : go.Slice<go.GoUInt8>));
_i = (_i - ((4 : go.GoInt)) : go.GoInt);
                _k++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1352"
        if ((_i > (0 : go.GoInt) : Bool)) {
            var _d:go._internal.math.big.Big_word.Word = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1354"
            {
                var _s = ((0u32 : go.GoUInt) : go.GoUInt);
                while ((_i > (0 : go.GoInt) : Bool)) {
                    _d = (_d | (((_buf[(_i - (1 : go.GoInt) : go.GoInt)] : go._internal.math.big.Big_word.Word) << _s : go._internal.math.big.Big_word.Word)) : go._internal.math.big.Big_word.Word);
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1356"
                    _i--;
                    _s = (_s + ((8u32 : go.GoUInt)) : go.GoUInt);
                };
            };
            _z[((_z.length) - (1 : go.GoInt) : go.GoInt)] = _d;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1361"
        return _z._norm();
    }
    @:keep
    @:tdfield
    static public function _bytes( _z:go._internal.math.big.Big_t_nat.T_nat, _buf:go.Slice<go.GoUInt8>):go.GoInt {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        var _i = (0 : go.GoInt);
        _i = (_buf.length);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1312"
        if (_z != null) for (__7 => _d in _z) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1313"
            {
                var _j = (0 : go.GoInt);
                while ((_j < (4 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1314"
                    _i--;
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1315"
                    if ((_i >= (0 : go.GoInt) : Bool)) {
                        _buf[(_i : go.GoInt)] = (_d : go.GoUInt8);
                    } else if ((_d : go.GoUInt8) != ((0 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1318"
                        throw new go.AnyInterface(("math/big: buffer too small to fit value" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                    };
_d = (_d >> ((8i64 : go.GoUInt64)) : go._internal.math.big.Big_word.Word);
                    _j++;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1324"
        if ((_i < (0 : go.GoInt) : Bool)) {
            _i = (0 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1327"
        while (((_i < (_buf.length) : Bool) && (_buf[(_i : go.GoInt)] == (0 : go.GoUInt8)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1328"
            _i++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1331"
        return _i;
    }
    @:keep
    @:tdfield
    static public function _expNNMontgomery( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat, _m:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        var _numWords = (_m.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1217"
        if (((_x.length) > _numWords : Bool)) {
            {
                var __tmp__ = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._div(null, _x, _m);
                _x = @:tmpset0 __tmp__._1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1221"
        if (((_x.length) < _numWords : Bool)) {
            var _rr = (new go.Slice<go._internal.math.big.Big_word.Word>((_numWords : go.GoInt).toBasic(), 0).__setNumber32__() : go._internal.math.big.Big_t_nat.T_nat);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1223"
            _rr.__copyTo__(_x);
            _x = _rr;
        };
        var _k0 = ((2u32 : go._internal.math.big.Big_word.Word) - _m[(0 : go.GoInt)] : go._internal.math.big.Big_word.Word);
        var _t = (_m[(0 : go.GoInt)] - (1u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1232"
        {
            var _i = (1 : go.GoInt);
            while ((_i < (32 : go.GoInt) : Bool)) {
                _t = (_t * (_t) : go._internal.math.big.Big_word.Word);
_k0 = (_k0 * ((_t + (1u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word)) : go._internal.math.big.Big_word.Word);
                _i = (_i << ((1i64 : go.GoUInt64)) : go.GoInt);
            };
        };
        _k0 = -_k0;
        var rR = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._setWord((1u32 : go._internal.math.big.Big_word.Word)) : go._internal.math.big.Big_t_nat.T_nat);
        var _zz = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._shl(rR, ((((2 : go.GoInt) * _numWords : go.GoInt) * (32 : go.GoInt) : go.GoInt) : go.GoUInt)) : go._internal.math.big.Big_t_nat.T_nat);
        {
            var __tmp__ = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._div(rR, _zz, _m);
            rR = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1242"
        if (((rR.length) < _numWords : Bool)) {
            _zz = _zz._make(_numWords);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1244"
            _zz.__copyTo__(rR);
            rR = _zz;
        };
        var _one = (new go.Slice<go._internal.math.big.Big_word.Word>((_numWords : go.GoInt).toBasic(), 0).__setNumber32__() : go._internal.math.big.Big_t_nat.T_nat);
        _one[(0 : go.GoInt)] = (1u32 : go._internal.math.big.Big_word.Word);
        {};
        var _powers:go.GoArray<go._internal.math.big.Big_t_nat.T_nat> = new go.GoArray<go._internal.math.big.Big_t_nat.T_nat>(16, 16);
        _powers[(0 : go.GoInt)] = _powers[(0 : go.GoInt)]._montgomery(_one, rR, _m, _k0, _numWords);
        _powers[(1 : go.GoInt)] = _powers[(1 : go.GoInt)]._montgomery(_x, rR, _m, _k0, _numWords);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1256"
        {
            var _i = (2 : go.GoInt);
            while ((_i < (16 : go.GoInt) : Bool)) {
                _powers[(_i : go.GoInt)] = _powers[(_i : go.GoInt)]._montgomery(_powers[(_i - (1 : go.GoInt) : go.GoInt)], _powers[(1 : go.GoInt)], _m, _k0, _numWords);
                _i++;
            };
        };
        _z = _z._make(_numWords);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1262"
        _z.__copyTo__(_powers[(0 : go.GoInt)]);
        _zz = _zz._make(_numWords);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1267"
        {
            var _i = ((_y.length) - (1 : go.GoInt) : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                var _yi = (_y[(_i : go.GoInt)] : go._internal.math.big.Big_word.Word);
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1269"
                {
                    var _j = (0 : go.GoInt);
                    while ((_j < (32 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1270"
                        if (((_i != ((_y.length) - (1 : go.GoInt) : go.GoInt)) || (_j != (0 : go.GoInt)) : Bool)) {
                            _zz = _zz._montgomery(_z, _z, _m, _k0, _numWords);
                            _z = _z._montgomery(_zz, _zz, _m, _k0, _numWords);
                            _zz = _zz._montgomery(_z, _z, _m, _k0, _numWords);
                            _z = _z._montgomery(_zz, _zz, _m, _k0, _numWords);
                        };
_zz = _zz._montgomery(_z, _powers[((_yi >> (28i64 : go.GoUInt64) : go._internal.math.big.Big_word.Word) : go.GoInt)], _m, _k0, _numWords);
{
                            final __tmp__0 = _zz;
                            final __tmp__1 = _z;
                            _z = @:binopAssign __tmp__0;
                            _zz = @:binopAssign __tmp__1;
                        };
_yi = (_yi << ((4i64 : go.GoUInt64)) : go._internal.math.big.Big_word.Word);
                        _j = (_j + ((4 : go.GoInt)) : go.GoInt);
                    };
                };
                _i--;
            };
        };
        _zz = _zz._montgomery(_z, _one, _m, _k0, _numWords);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1286"
        if ((_zz._cmp(_m) >= (0 : go.GoInt) : Bool)) {
            _zz = _zz._sub(_zz, _m);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1295"
            if ((_zz._cmp(_m) >= (0 : go.GoInt) : Bool)) {
                {
                    var __tmp__ = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._div(null, _zz, _m);
                    _zz = @:tmpset0 __tmp__._1;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1300"
        return _zz._norm();
    }
    @:keep
    @:tdfield
    static public function _expNNWindowed( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat, _logM:go.GoUInt):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1114"
        if (((_y.length) <= (1 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1115"
            throw new go.AnyInterface(("big: misuse of expNNWindowed" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1117"
        if ((_x[(0 : go.GoInt)] & (1u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) == ((0u32 : go._internal.math.big.Big_word.Word))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1120"
            return _z._setWord((0u32 : go._internal.math.big.Big_word.Word));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1122"
        if (_logM == ((1u32 : go.GoUInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1123"
            return _z._setWord((1u32 : go._internal.math.big.Big_word.Word));
        };
        var _w = (((((_logM + (32u32 : go.GoUInt) : go.GoUInt) - (1u32 : go.GoUInt) : go.GoUInt)) / (32u32 : go.GoUInt) : go.GoUInt) : go.GoInt);
        var _zzp = go._internal.math.big.Big__getnat._getNat(_w);
        var _zz = (_zzp : go._internal.math.big.Big_t_nat.T_nat);
        {};
        var _powers:go.GoArray<go.Ref<go._internal.math.big.Big_t_nat.T_nat>> = new go.GoArray<go.Ref<go._internal.math.big.Big_t_nat.T_nat>>(16, 16);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1135"
        for (_i => _ in _powers.__copy__()) {
            _powers[(_i : go.GoInt)] = go._internal.math.big.Big__getnat._getNat(_w);
        };
        @:_1 (_powers[(0 : go.GoInt)] : go._internal.math.big.Big_t_nat.T_nat).__setData__((@:checkr _powers[(0 : go.GoInt)] ?? throw "null pointer dereference")._set(go._internal.math.big.Big__natone._natOne));
        @:_1 (_powers[(1 : go.GoInt)] : go._internal.math.big.Big_t_nat.T_nat).__setData__((@:checkr _powers[(1 : go.GoInt)] ?? throw "null pointer dereference")._trunc(_x, _logM));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1140"
        {
            var _i = (2 : go.GoInt);
            while ((_i < (16 : go.GoInt) : Bool)) {
                var __tv0 = _powers[(_i / (2 : go.GoInt) : go.GoInt)], __tv1 = _powers[(_i : go.GoInt)], __tv2 = _powers[(_i + (1 : go.GoInt) : go.GoInt)];
var _p1 = __tv2, _p = __tv1, _p2 = __tv0;
@:_1 (_p : go._internal.math.big.Big_t_nat.T_nat).__setData__((@:checkr _p ?? throw "null pointer dereference")._sqr((_p2 : go._internal.math.big.Big_t_nat.T_nat)));
@:_1 (_p : go._internal.math.big.Big_t_nat.T_nat).__setData__((@:checkr _p ?? throw "null pointer dereference")._trunc((_p : go._internal.math.big.Big_t_nat.T_nat), _logM));
@:_1 (_p1 : go._internal.math.big.Big_t_nat.T_nat).__setData__((@:checkr _p1 ?? throw "null pointer dereference")._mul((_p : go._internal.math.big.Big_t_nat.T_nat), _x));
@:_1 (_p1 : go._internal.math.big.Big_t_nat.T_nat).__setData__((@:checkr _p1 ?? throw "null pointer dereference")._trunc((_p1 : go._internal.math.big.Big_t_nat.T_nat), _logM));
                _i = (_i + ((2 : go.GoInt)) : go.GoInt);
            };
        };
        var _i = ((_y.length) - (1 : go.GoInt) : go.GoInt);
        var _mtop = ((((_logM - (2u32 : go.GoUInt) : go.GoUInt)) / (32u32 : go.GoUInt) : go.GoUInt) : go.GoInt);
        var _mmask = (-1u32 : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1156"
        {
            var _mbits = (((_logM - (1u32 : go.GoUInt) : go.GoUInt)) & (31u32 : go.GoUInt) : go.GoUInt);
            if (_mbits != ((0u32 : go.GoUInt))) {
                _mmask = ((((1u32 : go._internal.math.big.Big_word.Word) << _mbits : go._internal.math.big.Big_word.Word)) - (1u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1159"
        if ((_i > _mtop : Bool)) {
            _i = _mtop;
        };
        var _advance = (false : Bool);
        _z = _z._setWord((1u32 : go._internal.math.big.Big_word.Word));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1164"
        while ((_i >= (0 : go.GoInt) : Bool)) {
            var _yi = (_y[(_i : go.GoInt)] : go._internal.math.big.Big_word.Word);
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1166"
            if (_i == (_mtop)) {
                _yi = (_yi & (_mmask) : go._internal.math.big.Big_word.Word);
            };
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1169"
            {
                var _j = (0 : go.GoInt);
                while ((_j < (32 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1170"
                    if (_advance) {
                        _zz = _zz._sqr(_z);
                        {
                            final __tmp__0 = _z;
                            final __tmp__1 = _zz;
                            _zz = @:binopAssign __tmp__0;
                            _z = @:binopAssign __tmp__1;
                        };
                        _z = _z._trunc(_z, _logM);
                        _zz = _zz._sqr(_z);
                        {
                            final __tmp__0 = _z;
                            final __tmp__1 = _zz;
                            _zz = @:binopAssign __tmp__0;
                            _z = @:binopAssign __tmp__1;
                        };
                        _z = _z._trunc(_z, _logM);
                        _zz = _zz._sqr(_z);
                        {
                            final __tmp__0 = _z;
                            final __tmp__1 = _zz;
                            _zz = @:binopAssign __tmp__0;
                            _z = @:binopAssign __tmp__1;
                        };
                        _z = _z._trunc(_z, _logM);
                        _zz = _zz._sqr(_z);
                        {
                            final __tmp__0 = _z;
                            final __tmp__1 = _zz;
                            _zz = @:binopAssign __tmp__0;
                            _z = @:binopAssign __tmp__1;
                        };
                        _z = _z._trunc(_z, _logM);
                    };
_zz = _zz._mul(_z, (_powers[((_yi >> (28i64 : go.GoUInt64) : go._internal.math.big.Big_word.Word) : go.GoInt)] : go._internal.math.big.Big_t_nat.T_nat));
{
                        final __tmp__0 = _z;
                        final __tmp__1 = _zz;
                        _zz = @:binopAssign __tmp__0;
                        _z = @:binopAssign __tmp__1;
                    };
_z = _z._trunc(_z, _logM);
_yi = (_yi << ((4i64 : go.GoUInt64)) : go._internal.math.big.Big_word.Word);
_advance = true;
                    _j = (_j + ((4 : go.GoInt)) : go.GoInt);
                };
            };
            _i--;
        };
        @:_1 (_zzp : go._internal.math.big.Big_t_nat.T_nat).__setData__(_zz);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1202"
        go._internal.math.big.Big__putnat._putNat(_zzp);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1203"
        for (_i => _ in _powers.__copy__()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1204"
            go._internal.math.big.Big__putnat._putNat(_powers[(_i : go.GoInt)]);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1207"
        return _z._norm();
    }
    @:keep
    @:tdfield
    static public function _expNNMontgomeryEven( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat, _m:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        var _n = (_m._trailingZeroBits() : go.GoUInt);
        var _m1 = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._shl(go._internal.math.big.Big__natone._natOne, _n) : go._internal.math.big.Big_t_nat.T_nat);
        var _m2 = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._shr(_m, _n) : go._internal.math.big.Big_t_nat.T_nat);
        var _z1 = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._expNN(_x, _y, _m1, false) : go._internal.math.big.Big_t_nat.T_nat);
        var _z2 = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._expNN(_x, _y, _m2, false) : go._internal.math.big.Big_t_nat.T_nat);
        _z = _z._set(_z2);
        _z1 = _z1._subMod2N(_z1, _z2, _n);
        var _m2inv = ((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._modInverse(_m2, _m1) : go._internal.math.big.Big_t_nat.T_nat);
        _z2 = _z2._mul(_z1, _m2inv);
        _z2 = _z2._trunc(_z2, _n);
        _z = _z._add(_z, _z1._mul(_z2, _m2));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1108"
        return _z;
    }
    @:keep
    @:tdfield
    static public function _expNN( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat, _m:go._internal.math.big.Big_t_nat.T_nat, _slow:Bool):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L947"
        if ((go._internal.math.big.Big__alias._alias(_z, _x) || go._internal.math.big.Big__alias._alias(_z, _y) : Bool)) {
            _z = null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L953"
        if (((_m.length == (1 : go.GoInt)) && (_m[(0 : go.GoInt)] == (1u32 : go._internal.math.big.Big_word.Word)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L954"
            return _z._setWord((0u32 : go._internal.math.big.Big_word.Word));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L959"
        if ((_y.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L960"
            return _z._setWord((1u32 : go._internal.math.big.Big_word.Word));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L965"
        if ((_x.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L966"
            return _z._setWord((0u32 : go._internal.math.big.Big_word.Word));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L971"
        if (((_x.length == (1 : go.GoInt)) && (_x[(0 : go.GoInt)] == (1u32 : go._internal.math.big.Big_word.Word)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L972"
            return _z._setWord((1u32 : go._internal.math.big.Big_word.Word));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L977"
        if (((_y.length == (1 : go.GoInt)) && (_y[(0 : go.GoInt)] == (1u32 : go._internal.math.big.Big_word.Word)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L978"
            if ((_m.length) != ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L979"
                return _z._rem(_x, _m);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L981"
            return _z._set(_x);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L985"
        if ((_m.length) != ((0 : go.GoInt))) {
            _z = _z._make((_m.length));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L994"
            if ((((_y.length) > (1 : go.GoInt) : Bool) && !_slow : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L995"
                if ((_m[(0 : go.GoInt)] & (1u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) == ((1u32 : go._internal.math.big.Big_word.Word))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L996"
                    return _z._expNNMontgomery(_x, _y, _m);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L998"
                {
                    var __tmp__ = _m._isPow2(), _logM:go.GoUInt = __tmp__._0, _ok:Bool = __tmp__._1;
                    if (_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L999"
                        return _z._expNNWindowed(_x, _y, _logM);
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1001"
                return _z._expNNMontgomeryEven(_x, _y, _m);
            };
        };
        _z = _z._set(_x);
        var _v = (_y[((_y.length) - (1 : go.GoInt) : go.GoInt)] : go._internal.math.big.Big_word.Word);
        var _shift = (go._internal.math.big.Big__nlz._nlz(_v) + (1u32 : go.GoUInt) : go.GoUInt);
        _v = (_v << (_shift) : go._internal.math.big.Big_word.Word);
        var _q:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
        {};
        var _w = ((32 : go.GoInt) - (_shift : go.GoInt) : go.GoInt);
        var _zz:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat), _r:go._internal.math.big.Big_t_nat.T_nat = (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1021"
        {
            var _j = (0 : go.GoInt);
            while ((_j < _w : Bool)) {
                _zz = _zz._sqr(_z);
{
                    final __tmp__0 = _z;
                    final __tmp__1 = _zz;
                    _zz = @:binopAssign __tmp__0;
                    _z = @:binopAssign __tmp__1;
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1025"
                if ((_v & (-2147483648u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) != ((0u32 : go._internal.math.big.Big_word.Word))) {
                    _zz = _zz._mul(_z, _x);
                    {
                        final __tmp__0 = _z;
                        final __tmp__1 = _zz;
                        _zz = @:binopAssign __tmp__0;
                        _z = @:binopAssign __tmp__1;
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1030"
                if ((_m.length) != ((0 : go.GoInt))) {
                    {
                        var __tmp__ = _zz._div(_r, _z, _m);
                        _zz = @:tmpset0 __tmp__._0;
                        _r = @:tmpset0 __tmp__._1;
                    };
                    {
                        final __tmp__0 = _q;
                        final __tmp__1 = _z;
                        final __tmp__2 = _zz;
                        final __tmp__3 = _r;
                        _zz = @:binopAssign __tmp__0;
                        _r = @:binopAssign __tmp__1;
                        _q = @:binopAssign __tmp__2;
                        _z = @:binopAssign __tmp__3;
                    };
                };
_v = (_v << ((1i64 : go.GoUInt64)) : go._internal.math.big.Big_word.Word);
                _j++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1038"
        {
            var _i = ((_y.length) - (2 : go.GoInt) : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                _v = _y[(_i : go.GoInt)];
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1041"
                {
                    var _j = (0 : go.GoInt);
                    while ((_j < (32 : go.GoInt) : Bool)) {
                        _zz = _zz._sqr(_z);
{
                            final __tmp__0 = _z;
                            final __tmp__1 = _zz;
                            _zz = @:binopAssign __tmp__0;
                            _z = @:binopAssign __tmp__1;
                        };
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1045"
                        if ((_v & (-2147483648u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) != ((0u32 : go._internal.math.big.Big_word.Word))) {
                            _zz = _zz._mul(_z, _x);
                            {
                                final __tmp__0 = _z;
                                final __tmp__1 = _zz;
                                _zz = @:binopAssign __tmp__0;
                                _z = @:binopAssign __tmp__1;
                            };
                        };
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1050"
                        if ((_m.length) != ((0 : go.GoInt))) {
                            {
                                var __tmp__ = _zz._div(_r, _z, _m);
                                _zz = @:tmpset0 __tmp__._0;
                                _r = @:tmpset0 __tmp__._1;
                            };
                            {
                                final __tmp__0 = _q;
                                final __tmp__1 = _z;
                                final __tmp__2 = _zz;
                                final __tmp__3 = _r;
                                _zz = @:binopAssign __tmp__0;
                                _r = @:binopAssign __tmp__1;
                                _q = @:binopAssign __tmp__2;
                                _z = @:binopAssign __tmp__3;
                            };
                        };
_v = (_v << ((1i64 : go.GoUInt64)) : go._internal.math.big.Big_word.Word);
                        _j++;
                    };
                };
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L1059"
        return _z._norm();
    }
    @:keep
    @:tdfield
    static public function _random( _z:go._internal.math.big.Big_t_nat.T_nat, _rand:go.Ref<go._internal.math.rand.Rand_rand.Rand>, _limit:go._internal.math.big.Big_t_nat.T_nat, _n:go.GoInt):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L911"
        if (go._internal.math.big.Big__alias._alias(_z, _limit)) {
            _z = null;
        };
        _z = _z._make((_limit.length));
        var _bitLengthOfMSW = ((_n % (32 : go.GoInt) : go.GoInt) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L917"
        if (_bitLengthOfMSW == ((0u32 : go.GoUInt))) {
            _bitLengthOfMSW = (32u32 : go.GoUInt);
        };
        var _mask = (((((1u32 : go._internal.math.big.Big_word.Word) << _bitLengthOfMSW : go._internal.math.big.Big_word.Word)) - (1u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L922"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L923"
            {
                final __value__ = (32 : go.GoInt);
                if (__value__ == ((32 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L925"
                    if (_z != null) for (_i => _ in _z) {
                        _z[(_i : go.GoInt)] = (_rand.uint32() : go._internal.math.big.Big_word.Word);
                    };
                } else if (__value__ == ((64 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L929"
                    if (_z != null) for (_i => _ in _z) {
                        _z[(_i : go.GoInt)] = ((_rand.uint32() : go._internal.math.big.Big_word.Word) | ((_rand.uint32() : go._internal.math.big.Big_word.Word) << (32i64 : go.GoUInt64) : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word);
                    };
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L933"
                    throw new go.AnyInterface(("unknown word size" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                };
            };
            _z[((_limit.length) - (1 : go.GoInt) : go.GoInt)] = (_z[((_limit.length) - (1 : go.GoInt) : go.GoInt)] & (_mask) : go._internal.math.big.Big_word.Word);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L936"
            if ((_z._cmp(_limit) < (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L937"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L941"
        return _z._norm();
    }
    @:keep
    @:tdfield
    static public function _xor( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        var _m = (_x.length : go.GoInt);
        var _n = (_y.length : go.GoInt);
        var _s = (_x : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L893"
        if ((_m < _n : Bool)) {
            {
                final __tmp__0 = _m;
                final __tmp__1 = _n;
                _n = @:binopAssign __tmp__0;
                _m = @:binopAssign __tmp__1;
            };
            _s = _y;
        };
        _z = _z._make(_m);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L900"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _n : Bool)) {
                _z[(_i : go.GoInt)] = (_x[(_i : go.GoInt)] ^ _y[(_i : go.GoInt)] : go._internal.math.big.Big_word.Word);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L903"
        (_z.__slice__(_n, _m) : go._internal.math.big.Big_t_nat.T_nat).__copyTo__((_s.__slice__(_n, _m) : go._internal.math.big.Big_t_nat.T_nat));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L905"
        return _z._norm();
    }
    @:keep
    @:tdfield
    static public function _or( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        var _m = (_x.length : go.GoInt);
        var _n = (_y.length : go.GoInt);
        var _s = (_x : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L874"
        if ((_m < _n : Bool)) {
            {
                final __tmp__0 = _m;
                final __tmp__1 = _n;
                _n = @:binopAssign __tmp__0;
                _m = @:binopAssign __tmp__1;
            };
            _s = _y;
        };
        _z = _z._make(_m);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L881"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _n : Bool)) {
                _z[(_i : go.GoInt)] = (_x[(_i : go.GoInt)] | _y[(_i : go.GoInt)] : go._internal.math.big.Big_word.Word);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L884"
        (_z.__slice__(_n, _m) : go._internal.math.big.Big_t_nat.T_nat).__copyTo__((_s.__slice__(_n, _m) : go._internal.math.big.Big_t_nat.T_nat));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L886"
        return _z._norm();
    }
    @:keep
    @:tdfield
    static public function _andNot( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        var _m = (_x.length : go.GoInt);
        var _n = (_y.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L856"
        if ((_n > _m : Bool)) {
            _n = _m;
        };
        _z = _z._make(_m);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L862"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _n : Bool)) {
                _z[(_i : go.GoInt)] = (_x[(_i : go.GoInt)] & ((_y[(_i : go.GoInt)] ^ (-1i64 : go.GoInt32) : go._internal.math.big.Big_word.Word)) : go._internal.math.big.Big_word.Word);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L865"
        (_z.__slice__(_n, _m) : go._internal.math.big.Big_t_nat.T_nat).__copyTo__((_x.__slice__(_n, _m) : go._internal.math.big.Big_t_nat.T_nat));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L867"
        return _z._norm();
    }
    @:keep
    @:tdfield
    static public function _trunc( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _n:go.GoUInt):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        var _w = ((((_n + (32u32 : go.GoUInt) : go.GoUInt) - (1u32 : go.GoUInt) : go.GoUInt)) / (32u32 : go.GoUInt) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L842"
        if (((_x.length : go.GoUInt) < _w : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L843"
            return _z._set(_x);
        };
        _z = _z._make((_w : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L846"
        _z.__copyTo__(_x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L847"
        if ((_n % (32u32 : go.GoUInt) : go.GoUInt) != ((0u32 : go.GoUInt))) {
            _z[((_z.length) - (1 : go.GoInt) : go.GoInt)] = (_z[((_z.length) - (1 : go.GoInt) : go.GoInt)] & ((((1u32 : go._internal.math.big.Big_word.Word) << ((_n % (32u32 : go.GoUInt) : go.GoUInt)) : go._internal.math.big.Big_word.Word) - (1u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word)) : go._internal.math.big.Big_word.Word);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L850"
        return _z._norm();
    }
    @:keep
    @:tdfield
    static public function _and( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        var _m = (_x.length : go.GoInt);
        var _n = (_y.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L826"
        if ((_m > _n : Bool)) {
            _m = _n;
        };
        _z = _z._make(_m);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L832"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _m : Bool)) {
                _z[(_i : go.GoInt)] = (_x[(_i : go.GoInt)] & _y[(_i : go.GoInt)] : go._internal.math.big.Big_word.Word);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L836"
        return _z._norm();
    }
    @:keep
    @:tdfield
    static public function _sticky( _x:go._internal.math.big.Big_t_nat.T_nat, _i:go.GoUInt):go.GoUInt {
        @:recv var _x:go._internal.math.big.Big_t_nat.T_nat = _x;
        var _j = (_i / (32u32 : go.GoUInt) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L805"
        if ((_j >= (_x.length : go.GoUInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L806"
            if ((_x.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L807"
                return (0u32 : go.GoUInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L809"
            return (1u32 : go.GoUInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L812"
        if ((_x.__slice__(0, _j) : go._internal.math.big.Big_t_nat.T_nat) != null) for (__7 => _x in (_x.__slice__(0, _j) : go._internal.math.big.Big_t_nat.T_nat)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L813"
            if (_x != ((0u32 : go._internal.math.big.Big_word.Word))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L814"
                return (1u32 : go.GoUInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L817"
        if ((_x[(_j : go.GoInt)] << (((32u32 : go.GoUInt) - (_i % (32u32 : go.GoUInt) : go.GoUInt) : go.GoUInt)) : go._internal.math.big.Big_word.Word) != ((0u32 : go._internal.math.big.Big_word.Word))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L818"
            return (1u32 : go.GoUInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L820"
        return (0u32 : go.GoUInt);
    }
    @:keep
    @:tdfield
    static public function _bit( _x:go._internal.math.big.Big_t_nat.T_nat, _i:go.GoUInt):go.GoUInt {
        @:recv var _x:go._internal.math.big.Big_t_nat.T_nat = _x;
        var _j = (_i / (32u32 : go.GoUInt) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L794"
        if ((_j >= (_x.length : go.GoUInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L795"
            return (0u32 : go.GoUInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L798"
        return (((_x[(_j : go.GoInt)] >> ((_i % (32u32 : go.GoUInt) : go.GoUInt)) : go._internal.math.big.Big_word.Word) & (1u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word) : go.GoUInt);
    }
    @:keep
    @:tdfield
    static public function _setBit( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _i:go.GoUInt, _b:go.GoUInt):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        var _j = ((_i / (32u32 : go.GoUInt) : go.GoUInt) : go.GoInt);
        var _m = ((1u32 : go._internal.math.big.Big_word.Word) << ((_i % (32u32 : go.GoUInt) : go.GoUInt)) : go._internal.math.big.Big_word.Word);
        var _n = (_x.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L766"
        {
            final __value__ = _b;
            if (__value__ == ((0u32 : go.GoUInt))) {
                _z = _z._make(_n);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L769"
                _z.__copyTo__(_x);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L770"
                if ((_j >= _n : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L772"
                    return _z;
                };
                _z[(_j : go.GoInt)] = (_z[(_j : go.GoInt)] & (((_m) ^ (-1i64 : go.GoInt32) : go._internal.math.big.Big_word.Word)) : go._internal.math.big.Big_word.Word);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L775"
                return _z._norm();
            } else if (__value__ == ((1u32 : go.GoUInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L777"
                if ((_j >= _n : Bool)) {
                    _z = _z._make((_j + (1 : go.GoInt) : go.GoInt));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L779"
                    (_z.__slice__(_n) : go._internal.math.big.Big_t_nat.T_nat)._clear();
                } else {
                    _z = _z._make(_n);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L783"
                _z.__copyTo__(_x);
                _z[(_j : go.GoInt)] = (_z[(_j : go.GoInt)] | (_m) : go._internal.math.big.Big_word.Word);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L786"
                return _z;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L788"
        throw new go.AnyInterface(("set bit is not 0 or 1" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
    }
    @:keep
    @:tdfield
    static public function _shr( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _s:go.GoUInt):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L740"
        if (_s == ((0u32 : go.GoUInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L741"
            if (go._internal.math.big.Big__same._same(_z, _x)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L742"
                return _z;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L744"
            if (!go._internal.math.big.Big__alias._alias(_z, _x)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L745"
                return _z._set(_x);
            };
        };
        var _m = (_x.length : go.GoInt);
        var _n = (_m - ((_s / (32u32 : go.GoUInt) : go.GoUInt) : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L751"
        if ((_n <= (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L752"
            return (_z.__slice__(0, (0 : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
        };
        _z = _z._make(_n);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L757"
        go._internal.math.big.Big__shrvu._shrVU(_z, (_x.__slice__((_m - _n : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat), (_s % (32u32 : go.GoUInt) : go.GoUInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L759"
        return _z._norm();
    }
    @:keep
    @:tdfield
    static public function _shl( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _s:go.GoUInt):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L715"
        if (_s == ((0u32 : go.GoUInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L716"
            if (go._internal.math.big.Big__same._same(_z, _x)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L717"
                return _z;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L719"
            if (!go._internal.math.big.Big__alias._alias(_z, _x)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L720"
                return _z._set(_x);
            };
        };
        var _m = (_x.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L725"
        if (_m == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L726"
            return (_z.__slice__(0, (0 : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
        };
        var _n = (_m + ((_s / (32u32 : go.GoUInt) : go.GoUInt) : go.GoInt) : go.GoInt);
        _z = _z._make((_n + (1 : go.GoInt) : go.GoInt));
        _z[(_n : go.GoInt)] = go._internal.math.big.Big__shlvu._shlVU((_z.__slice__((_n - _m : go.GoInt), _n) : go._internal.math.big.Big_t_nat.T_nat), _x, (_s % (32u32 : go.GoUInt) : go.GoUInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L733"
        (_z.__slice__((0 : go.GoInt), (_n - _m : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat)._clear();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L735"
        return _z._norm();
    }
    @:keep
    @:tdfield
    static public function _isPow2( _x:go._internal.math.big.Big_t_nat.T_nat):{ var _0 : go.GoUInt; var _1 : Bool; } {
        @:recv var _x:go._internal.math.big.Big_t_nat.T_nat = _x;
        var _i:go.GoUInt = (0 : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L700"
        while (_x[(_i : go.GoInt)] == ((0u32 : go._internal.math.big.Big_word.Word))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L701"
            _i++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L703"
        if (((_i == ((_x.length : go.GoUInt) - (1u32 : go.GoUInt) : go.GoUInt)) && ((_x[(_i : go.GoInt)] & ((_x[(_i : go.GoInt)] - (1u32 : go._internal.math.big.Big_word.Word) : go._internal.math.big.Big_word.Word)) : go._internal.math.big.Big_word.Word) == (0u32 : go._internal.math.big.Big_word.Word)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L704"
            return { _0 : ((_i * (32u32 : go.GoUInt) : go.GoUInt) + (go._internal.math.bits.Bits_trailingzeros.trailingZeros((_x[(_i : go.GoInt)] : go.GoUInt)) : go.GoUInt) : go.GoUInt), _1 : true };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L706"
        return { _0 : (0u32 : go.GoUInt), _1 : false };
    }
    @:keep
    @:tdfield
    static public function _trailingZeroBits( _x:go._internal.math.big.Big_t_nat.T_nat):go.GoUInt {
        @:recv var _x:go._internal.math.big.Big_t_nat.T_nat = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L686"
        if ((_x.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L687"
            return (0u32 : go.GoUInt);
        };
        var _i:go.GoUInt = (0 : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L690"
        while (_x[(_i : go.GoInt)] == ((0u32 : go._internal.math.big.Big_word.Word))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L691"
            _i++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L694"
        return ((_i * (32u32 : go.GoUInt) : go.GoUInt) + (go._internal.math.bits.Bits_trailingzeros.trailingZeros((_x[(_i : go.GoInt)] : go.GoUInt)) : go.GoUInt) : go.GoUInt);
    }
    @:keep
    @:tdfield
    static public function _bitLen( _x:go._internal.math.big.Big_t_nat.T_nat):go.GoInt {
        @:recv var _x:go._internal.math.big.Big_t_nat.T_nat = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L667"
        {
            var _i = ((_x.length) - (1 : go.GoInt) : go.GoInt);
            if ((_i >= (0 : go.GoInt) : Bool)) {
                var _top = (_x[(_i : go.GoInt)] : go.GoUInt);
                _top = (_top | ((_top >> (1i64 : go.GoUInt64) : go.GoUInt)) : go.GoUInt);
                _top = (_top | ((_top >> (2i64 : go.GoUInt64) : go.GoUInt)) : go.GoUInt);
                _top = (_top | ((_top >> (4i64 : go.GoUInt64) : go.GoUInt)) : go.GoUInt);
                _top = (_top | ((_top >> (8i64 : go.GoUInt64) : go.GoUInt)) : go.GoUInt);
                _top = (_top | ((_top >> (16i64 : go.GoUInt64) : go.GoUInt)) : go.GoUInt);
                _top = (_top | (((_top >> (16i64 : go.GoUInt64) : go.GoUInt) >> (16i64 : go.GoUInt64) : go.GoUInt)) : go.GoUInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L678"
                return ((_i * (32 : go.GoInt) : go.GoInt) + go._internal.math.bits.Bits_len.len(_top) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L680"
        return (0 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _mulRange( _z:go._internal.math.big.Big_t_nat.T_nat, _a:go.GoUInt64, _b:go.GoUInt64):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L623"
        if (_a == ((0i64 : go.GoUInt64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L626"
            return _z._setUint64((0i64 : go.GoUInt64));
        } else if ((_a > _b : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L628"
            return _z._setUint64((1i64 : go.GoUInt64));
        } else if (_a == (_b)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L630"
            return _z._setUint64(_a);
        } else if ((_a + (1i64 : go.GoUInt64) : go.GoUInt64) == (_b)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L632"
            return _z._mul((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._setUint64(_a), (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._setUint64(_b));
        };
        var _m = (((_a + _b : go.GoUInt64)) / (2i64 : go.GoUInt64) : go.GoUInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L635"
        return _z._mul((new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._mulRange(_a, _m), (new go._internal.math.big.Big_t_nat.T_nat(0, 0) : go._internal.math.big.Big_t_nat.T_nat)._mulRange((_m + (1i64 : go.GoUInt64) : go.GoUInt64), _b));
    }
    @:keep
    @:tdfield
    static public function _sqr( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        var _n = (_x.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L566"
        if (_n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L568"
            return (_z.__slice__(0, (0 : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
        } else if (_n == ((1 : go.GoInt))) {
            var _d = (_x[(0 : go.GoInt)] : go._internal.math.big.Big_word.Word);
            _z = _z._make((2 : go.GoInt));
            {
                var __tmp__ = go._internal.math.big.Big__mulww._mulWW(_d, _d);
                _z[(1 : go.GoInt)] = @:tmpset0 __tmp__._0;
                _z[(0 : go.GoInt)] = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L573"
            return _z._norm();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L576"
        if (go._internal.math.big.Big__alias._alias(_z, _x)) {
            _z = null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L580"
        if ((_n < go._internal.math.big.Big__basicsqrthreshold._basicSqrThreshold : Bool)) {
            _z = _z._make(((2 : go.GoInt) * _n : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L582"
            go._internal.math.big.Big__basicmul._basicMul(_z, _x, _x);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L583"
            return _z._norm();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L585"
        if ((_n < go._internal.math.big.Big__karatsubasqrthreshold._karatsubaSqrThreshold : Bool)) {
            _z = _z._make(((2 : go.GoInt) * _n : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L587"
            go._internal.math.big.Big__basicsqr._basicSqr(_z, _x);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L588"
            return _z._norm();
        };
        var _k = (go._internal.math.big.Big__karatsubalen._karatsubaLen(_n, go._internal.math.big.Big__karatsubasqrthreshold._karatsubaSqrThreshold) : go.GoInt);
        var _x0 = (_x.__slice__((0 : go.GoInt), _k) : go._internal.math.big.Big_t_nat.T_nat);
        _z = _z._make(go._internal.math.big.Big__max._max(((6 : go.GoInt) * _k : go.GoInt), ((2 : go.GoInt) * _n : go.GoInt)));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L600"
        go._internal.math.big.Big__karatsubasqr._karatsubaSqr(_z, _x0);
        _z = (_z.__slice__((0 : go.GoInt), ((2 : go.GoInt) * _n : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L602"
        (_z.__slice__(((2 : go.GoInt) * _k : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat)._clear();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L604"
        if ((_k < _n : Bool)) {
            var _tp = go._internal.math.big.Big__getnat._getNat(((2 : go.GoInt) * _k : go.GoInt));
            var _t = (_tp : go._internal.math.big.Big_t_nat.T_nat);
            var _x0 = (_x0._norm() : go._internal.math.big.Big_t_nat.T_nat);
            var _x1 = (_x.__slice__(_k) : go._internal.math.big.Big_t_nat.T_nat);
            _t = _t._mul(_x0, _x1);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L610"
            go._internal.math.big.Big__addat._addAt(_z, _t, _k);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L611"
            go._internal.math.big.Big__addat._addAt(_z, _t, _k);
            _t = _t._sqr(_x1);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L613"
            go._internal.math.big.Big__addat._addAt(_z, _t, ((2 : go.GoInt) * _k : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L614"
            go._internal.math.big.Big__putnat._putNat(_tp);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L617"
        return _z._norm();
    }
    @:keep
    @:tdfield
    static public function _mul( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        var _m = (_x.length : go.GoInt);
        var _n = (_y.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L416"
        if ((_m < _n : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L418"
            return _z._mul(_y, _x);
        } else if (((_m == (0 : go.GoInt)) || (_n == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L420"
            return (_z.__slice__(0, (0 : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
        } else if (_n == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L422"
            return _z._mulAddWW(_x, _y[(0 : go.GoInt)], (0u32 : go._internal.math.big.Big_word.Word));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L427"
        if ((go._internal.math.big.Big__alias._alias(_z, _x) || go._internal.math.big.Big__alias._alias(_z, _y) : Bool)) {
            _z = null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L432"
        if ((_n < go._internal.math.big.Big__karatsubathreshold._karatsubaThreshold : Bool)) {
            _z = _z._make((_m + _n : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L434"
            go._internal.math.big.Big__basicmul._basicMul(_z, _x, _y);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L435"
            return _z._norm();
        };
        var _k = (go._internal.math.big.Big__karatsubalen._karatsubaLen(_n, go._internal.math.big.Big__karatsubathreshold._karatsubaThreshold) : go.GoInt);
        var _x0 = (_x.__slice__((0 : go.GoInt), _k) : go._internal.math.big.Big_t_nat.T_nat);
        var _y0 = (_y.__slice__((0 : go.GoInt), _k) : go._internal.math.big.Big_t_nat.T_nat);
        _z = _z._make(go._internal.math.big.Big__max._max(((6 : go.GoInt) * _k : go.GoInt), (_m + _n : go.GoInt)));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L452"
        go._internal.math.big.Big__karatsuba._karatsuba(_z, _x0, _y0);
        _z = (_z.__slice__((0 : go.GoInt), (_m + _n : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L454"
        (_z.__slice__(((2 : go.GoInt) * _k : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat)._clear();
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L469"
        if (((_k < _n : Bool) || (_m != _n) : Bool)) {
            var _tp = go._internal.math.big.Big__getnat._getNat(((3 : go.GoInt) * _k : go.GoInt));
            var _t = (_tp : go._internal.math.big.Big_t_nat.T_nat);
            var _x0 = (_x0._norm() : go._internal.math.big.Big_t_nat.T_nat);
            var _y1 = (_y.__slice__(_k) : go._internal.math.big.Big_t_nat.T_nat);
            _t = _t._mul(_x0, _y1);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L477"
            go._internal.math.big.Big__addat._addAt(_z, _t, _k);
            var _y0 = (_y0._norm() : go._internal.math.big.Big_t_nat.T_nat);
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L481"
            {
                var _i = (_k : go.GoInt);
                while ((_i < (_x.length) : Bool)) {
                    var _xi = (_x.__slice__(_i) : go._internal.math.big.Big_t_nat.T_nat);
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L483"
                    if (((_xi.length) > _k : Bool)) {
                        _xi = (_xi.__slice__(0, _k) : go._internal.math.big.Big_t_nat.T_nat);
                    };
_xi = _xi._norm();
_t = _t._mul(_xi, _y0);
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L488"
                    go._internal.math.big.Big__addat._addAt(_z, _t, _i);
_t = _t._mul(_xi, _y1);
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L490"
                    go._internal.math.big.Big__addat._addAt(_z, _t, (_i + _k : go.GoInt));
                    _i = (_i + (_k) : go.GoInt);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L493"
            go._internal.math.big.Big__putnat._putNat(_tp);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L496"
        return _z._norm();
    }
    @:keep
    @:tdfield
    static public function _montgomery( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat, _m:go._internal.math.big.Big_t_nat.T_nat, _k:go._internal.math.big.Big_word.Word, _n:go.GoInt):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L221"
        if ((((_x.length) != (_n) || (_y.length) != (_n) : Bool) || (_m.length != _n) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L222"
            throw new go.AnyInterface(("math/big: mismatched montgomery number lengths" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        _z = _z._make((_n * (2 : go.GoInt) : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L225"
        _z._clear();
        var _c:go._internal.math.big.Big_word.Word = ((0 : go.GoUInt) : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L227"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _n : Bool)) {
                var _d = (_y[(_i : go.GoInt)] : go._internal.math.big.Big_word.Word);
var _c2 = (go._internal.math.big.Big__addmulvvw._addMulVVW((_z.__slice__(_i, (_n + _i : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat), _x, _d) : go._internal.math.big.Big_word.Word);
var _t = (_z[(_i : go.GoInt)] * _k : go._internal.math.big.Big_word.Word);
var _c3 = (go._internal.math.big.Big__addmulvvw._addMulVVW((_z.__slice__(_i, (_n + _i : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat), _m, _t) : go._internal.math.big.Big_word.Word);
var _cx = (_c + _c2 : go._internal.math.big.Big_word.Word);
var _cy = (_cx + _c3 : go._internal.math.big.Big_word.Word);
_z[(_n + _i : go.GoInt)] = _cy;
//"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L235"
                if (((_cx < _c2 : Bool) || (_cy < _c3 : Bool) : Bool)) {
                    _c = (1u32 : go._internal.math.big.Big_word.Word);
                } else {
                    _c = (0u32 : go._internal.math.big.Big_word.Word);
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L241"
        if (_c != ((0u32 : go._internal.math.big.Big_word.Word))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L242"
            go._internal.math.big.Big__subvv._subVV((_z.__slice__(0, _n) : go._internal.math.big.Big_t_nat.T_nat), (_z.__slice__(_n) : go._internal.math.big.Big_t_nat.T_nat), _m);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L244"
            (_z.__slice__(0, _n) : go._internal.math.big.Big_t_nat.T_nat).__copyTo__((_z.__slice__(_n) : go._internal.math.big.Big_t_nat.T_nat));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L246"
        return (_z.__slice__(0, _n) : go._internal.math.big.Big_t_nat.T_nat);
    }
    @:keep
    @:tdfield
    static public function _mulAddWW( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_word.Word, _r:go._internal.math.big.Big_word.Word):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        var _m = (_x.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L185"
        if (((_m == (0 : go.GoInt)) || (_y == (0u32 : go._internal.math.big.Big_word.Word)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L186"
            return _z._setWord(_r);
        };
        _z = _z._make((_m + (1 : go.GoInt) : go.GoInt));
        _z[(_m : go.GoInt)] = go._internal.math.big.Big__muladdvww._mulAddVWW((_z.__slice__((0 : go.GoInt), _m) : go._internal.math.big.Big_t_nat.T_nat), _x, _y, _r);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L193"
        return _z._norm();
    }
    @:keep
    @:tdfield
    static public function _cmp( _x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat):go.GoInt {
        @:recv var _x:go._internal.math.big.Big_t_nat.T_nat = _x;
        var _r = (0 : go.GoInt);
        var _m = (_x.length : go.GoInt);
        var _n = (_y.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L159"
        if (((_m != _n) || (_m == (0 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L160"
            if ((_m < _n : Bool)) {
                _r = (-1 : go.GoInt);
            } else if ((_m > _n : Bool)) {
                _r = (1 : go.GoInt);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L166"
            return _r;
        };
        var _i = (_m - (1 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L170"
        while (((_i > (0 : go.GoInt) : Bool) && (_x[(_i : go.GoInt)] == _y[(_i : go.GoInt)]) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L171"
            _i--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L174"
        if ((_x[(_i : go.GoInt)] < _y[(_i : go.GoInt)] : Bool)) {
            _r = (-1 : go.GoInt);
        } else if ((_x[(_i : go.GoInt)] > _y[(_i : go.GoInt)] : Bool)) {
            _r = (1 : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L180"
        return _r;
    }
    @:keep
    @:tdfield
    static public function _sub( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        var _m = (_x.length : go.GoInt);
        var _n = (_y.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L132"
        if ((_m < _n : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L134"
            throw new go.AnyInterface(("underflow" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        } else if (_m == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L137"
            return (_z.__slice__(0, (0 : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
        } else if (_n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L140"
            return _z._set(_x);
        };
        _z = _z._make(_m);
        var _c = (go._internal.math.big.Big__subvv._subVV((_z.__slice__((0 : go.GoInt), _n) : go._internal.math.big.Big_t_nat.T_nat), _x, _y) : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L146"
        if ((_m > _n : Bool)) {
            _c = go._internal.math.big.Big__subvw._subVW((_z.__slice__(_n) : go._internal.math.big.Big_t_nat.T_nat), (_x.__slice__(_n) : go._internal.math.big.Big_t_nat.T_nat), _c);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L149"
        if (_c != ((0u32 : go._internal.math.big.Big_word.Word))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L150"
            throw new go.AnyInterface(("underflow" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L153"
        return _z._norm();
    }
    @:keep
    @:tdfield
    static public function _add( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        var _m = (_x.length : go.GoInt);
        var _n = (_y.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L106"
        if ((_m < _n : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L108"
            return _z._add(_y, _x);
        } else if (_m == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L111"
            return (_z.__slice__(0, (0 : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
        } else if (_n == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L114"
            return _z._set(_x);
        };
        _z = _z._make((_m + (1 : go.GoInt) : go.GoInt));
        var _c = (go._internal.math.big.Big__addvv._addVV((_z.__slice__((0 : go.GoInt), _n) : go._internal.math.big.Big_t_nat.T_nat), _x, _y) : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L120"
        if ((_m > _n : Bool)) {
            _c = go._internal.math.big.Big__addvw._addVW((_z.__slice__(_n, _m) : go._internal.math.big.Big_t_nat.T_nat), (_x.__slice__(_n) : go._internal.math.big.Big_t_nat.T_nat), _c);
        };
        _z[(_m : go.GoInt)] = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L125"
        return _z._norm();
    }
    @:keep
    @:tdfield
    static public function _set( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        _z = _z._make((_x.length));
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L98"
        _z.__copyTo__(_x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L99"
        return _z;
    }
    @:keep
    @:tdfield
    static public function _setUint64( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go.GoUInt64):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L86"
        {
            var _w = (_x : go._internal.math.big.Big_word.Word);
            if ((_w : go.GoUInt64) == (_x)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L87"
                return _z._setWord(_w);
            };
        };
        _z = _z._make((2 : go.GoInt));
        _z[(1 : go.GoInt)] = ((_x >> (32i64 : go.GoUInt64) : go.GoUInt64) : go._internal.math.big.Big_word.Word);
        _z[(0 : go.GoInt)] = (_x : go._internal.math.big.Big_word.Word);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L93"
        return _z;
    }
    @:keep
    @:tdfield
    static public function _setWord( _z:go._internal.math.big.Big_t_nat.T_nat, _x:go._internal.math.big.Big_word.Word):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L76"
        if (_x == ((0u32 : go._internal.math.big.Big_word.Word))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L77"
            return (_z.__slice__(0, (0 : go.GoInt)) : go._internal.math.big.Big_t_nat.T_nat);
        };
        _z = _z._make((1 : go.GoInt));
        _z[(0 : go.GoInt)] = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L81"
        return _z;
    }
    @:keep
    @:tdfield
    static public function _make( _z:go._internal.math.big.Big_t_nat.T_nat, _n:go.GoInt):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L62"
        if ((_n <= _z.capacity : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L63"
            return (_z.__slice__(0, _n) : go._internal.math.big.Big_t_nat.T_nat);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L65"
        if (_n == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L67"
            return (new go.Slice<go._internal.math.big.Big_word.Word>((1 : go.GoInt).toBasic(), 0).__setNumber32__() : go._internal.math.big.Big_t_nat.T_nat);
        };
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L72"
        return (new go.Slice<go._internal.math.big.Big_word.Word>((_n : go.GoInt).toBasic(), (_n + (4 : go.GoInt) : go.GoInt)).__setNumber32__() : go._internal.math.big.Big_t_nat.T_nat);
    }
    @:keep
    @:tdfield
    static public function _norm( _z:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        var _i = (_z.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L55"
        while (((_i > (0 : go.GoInt) : Bool) && (_z[(_i - (1 : go.GoInt) : go.GoInt)] == (0u32 : go._internal.math.big.Big_word.Word)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L56"
            _i--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L58"
        return (_z.__slice__((0 : go.GoInt), _i) : go._internal.math.big.Big_t_nat.T_nat);
    }
    @:keep
    @:tdfield
    static public function _clear( _z:go._internal.math.big.Big_t_nat.T_nat):Void {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L48"
        if (_z != null) for (_i => _ in _z) {
            _z[(_i : go.GoInt)] = (0u32 : go._internal.math.big.Big_word.Word);
        };
    }
    @:keep
    @:tdfield
    static public function string( _z:go._internal.math.big.Big_t_nat.T_nat):go.GoString {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/nat.go#L44"
        return (("0x" : go.GoString) + (_z._itoa(false, (16 : go.GoInt)) : go.GoString)?.__copy__() : go.GoString)?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _modInverse( _z:go._internal.math.big.Big_t_nat.T_nat, _g:go._internal.math.big.Big_t_nat.T_nat, _n:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat {
        @:recv var _z:go._internal.math.big.Big_t_nat.T_nat = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/math/big/int.go#L932"
        return (go.Go.setRef(({ _abs : _z } : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>).modInverse((go.Go.setRef(({ _abs : _g } : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>), (go.Go.setRef(({ _abs : _n } : go._internal.math.big.Big_int_.Int_), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ })) : go.Ref<go._internal.math.big.Big_int_.Int_>))._abs;
    }
}
