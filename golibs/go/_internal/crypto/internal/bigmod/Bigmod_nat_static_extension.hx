package go._internal.crypto.internal.bigmod;
import go._internal.math.bits.Bits;
import go._internal.encoding.binary.Binary;
import go._internal.errors.Errors;
import go._internal.unsafe.Unsafe;
@:keep @:allow(go._internal.crypto.internal.bigmod.Bigmod.Nat_asInterface) class Nat_static_extension {
    @:keep
    @:tdfield
    static public function expShort( _out:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _e:go.GoUInt, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> {
        @:recv var _out:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _out;
        var _xR = go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat()._set(_x)._montgomeryRepresentation(_m);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L755"
        _out._resetFor(_m);
        (@:checkr _out ?? throw "null pointer dereference")._limbs[(0 : go.GoInt)] = (1u32 : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L757"
        _out._montgomeryRepresentation(_m);
        var _tmp = go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat().expandFor(_m);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L763"
        {
            var _i = ((32 : go.GoInt) - go._internal.crypto.internal.bigmod.Bigmod__bitlen._bitLen(_e) : go.GoInt);
            while ((_i < (32 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L764"
                _out._montgomeryMul(_out, _out, _m);
var _k = (((_e >> ((((32 : go.GoInt) - _i : go.GoInt) - (1 : go.GoInt) : go.GoInt)) : go.GoUInt)) & (1u32 : go.GoUInt) : go.GoUInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L766"
                _tmp._montgomeryMul(_out, _xR, _m);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L767"
                _out._assign(go._internal.crypto.internal.bigmod.Bigmod__cteq._ctEq(_k, (1u32 : go.GoUInt)), _tmp);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L769"
        return _out._montgomeryReduction(_m);
    }
    @:keep
    @:tdfield
    static public function exp( _out:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _e:go.Slice<go.GoUInt8>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> {
        @:recv var _out:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _out;
        var _table = (new go.GoArray<go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>>(15, 15, ...[
go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat(),
go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat(),
go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat(),
go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat(),
go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat(),
go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat(),
go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat(),
go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat(),
go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat(),
go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat(),
go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat(),
go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat(),
go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat(),
go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat(),
go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat()]) : go.GoArray<go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L715"
        _table[(0 : go.GoInt)]._set(_x)._montgomeryRepresentation(_m);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L716"
        {
            var _i = (1 : go.GoInt);
            while ((_i < (_table.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L717"
                _table[(_i : go.GoInt)]._montgomeryMul(_table[(_i - (1 : go.GoInt) : go.GoInt)], _table[(0 : go.GoInt)], _m);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L720"
        _out._resetFor(_m);
        (@:checkr _out ?? throw "null pointer dereference")._limbs[(0 : go.GoInt)] = (1u32 : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L722"
        _out._montgomeryRepresentation(_m);
        var _tmp = go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat().expandFor(_m);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L724"
        if (_e != null) for (__0 => _b in _e) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L725"
            if ((new go.Slice<go.GoInt>(2, 2, ...[(4 : go.GoInt), (0 : go.GoInt)]).__setNumber32__() : go.Slice<go.GoInt>) != null) for (__1 => _j in (new go.Slice<go.GoInt>(2, 2, ...[(4 : go.GoInt), (0 : go.GoInt)]).__setNumber32__() : go.Slice<go.GoInt>)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L728"
                _out._montgomeryMul(_out, _out, _m);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L729"
                _out._montgomeryMul(_out, _out, _m);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L730"
                _out._montgomeryMul(_out, _out, _m);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L731"
                _out._montgomeryMul(_out, _out, _m);
                var _k = ((((_b >> _j : go.GoUInt8)) & (15 : go.GoUInt8) : go.GoUInt8) : go.GoUInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L735"
                for (_i => _ in _table.__copy__()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L736"
                    _tmp._assign(go._internal.crypto.internal.bigmod.Bigmod__cteq._ctEq(_k, ((_i + (1 : go.GoInt) : go.GoInt) : go.GoUInt)), _table[(_i : go.GoInt)]);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L740"
                _tmp._montgomeryMul(_out, _tmp, _m);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L741"
                _out._assign(go._internal.crypto.internal.bigmod.Bigmod__not._not(go._internal.crypto.internal.bigmod.Bigmod__cteq._ctEq(_k, (0u32 : go.GoUInt))), _tmp);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L745"
        return _out._montgomeryReduction(_m);
    }
    @:keep
    @:tdfield
    static public function mul( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _y:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        var _xR = go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat()._set(_x)._montgomeryRepresentation(_m);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L696"
        return _x._montgomeryMul(_xR, _y, _m);
    }
    @:keep
    @:tdfield
    static public function _montgomeryMul( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _a:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _b:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        var _n = ((@:checkr (@:checkr _m ?? throw "null pointer dereference")._nat ?? throw "null pointer dereference")._limbs.length : go.GoInt);
        var _mLimbs = ((@:checkr (@:checkr _m ?? throw "null pointer dereference")._nat ?? throw "null pointer dereference")._limbs.__slice__(0, _n) : go.Slice<go.GoUInt>);
        var _aLimbs = ((@:checkr _a ?? throw "null pointer dereference")._limbs.__slice__(0, _n) : go.Slice<go.GoUInt>);
        var _bLimbs = ((@:checkr _b ?? throw "null pointer dereference")._limbs.__slice__(0, _n) : go.Slice<go.GoUInt>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L557"
        {
            final __value__ = _n;
            if (__value__ == ((32 : go.GoInt))) {
                {};
                var t = (new go.Slice<go.GoUInt>((64 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt>);
                var _c:go.GoUInt = (0 : go.GoUInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L627"
                {
                    var _i = (0 : go.GoInt);
                    while ((_i < (32 : go.GoInt) : Bool)) {
                        var _d = (_bLimbs[(_i : go.GoInt)] : go.GoUInt);
var _c1 = (go._internal.crypto.internal.bigmod.Bigmod__addmulvvw1024._addMulVVW1024(go.Go.pointer(t[(_i : go.GoInt)]), go.Go.pointer(_aLimbs[(0 : go.GoInt)]), _d) : go.GoUInt);
var y = (t[(_i : go.GoInt)] * (@:checkr _m ?? throw "null pointer dereference")._m0inv : go.GoUInt);
var _c2 = (go._internal.crypto.internal.bigmod.Bigmod__addmulvvw1024._addMulVVW1024(go.Go.pointer(t[(_i : go.GoInt)]), go.Go.pointer(_mLimbs[(0 : go.GoInt)]), y) : go.GoUInt);
{
                            var __tmp__ = go._internal.math.bits.Bits_add.add(_c1, _c2, _c);
                            t[((32 : go.GoInt) + _i : go.GoInt)] = @:tmpset0 __tmp__._0;
                            _c = @:tmpset0 __tmp__._1;
                        };
                        _i++;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L634"
                _x._reset((32 : go.GoInt))._limbs.__copyTo__((t.__slice__((32 : go.GoInt)) : go.Slice<go.GoUInt>));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L635"
                _x._maybeSubtractModulus((_c : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice), _m);
            } else if (__value__ == ((48 : go.GoInt))) {
                {};
                var t = (new go.Slice<go.GoUInt>((96 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt>);
                var _c:go.GoUInt = (0 : go.GoUInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L641"
                {
                    var _i = (0 : go.GoInt);
                    while ((_i < (48 : go.GoInt) : Bool)) {
                        var _d = (_bLimbs[(_i : go.GoInt)] : go.GoUInt);
var _c1 = (go._internal.crypto.internal.bigmod.Bigmod__addmulvvw1536._addMulVVW1536(go.Go.pointer(t[(_i : go.GoInt)]), go.Go.pointer(_aLimbs[(0 : go.GoInt)]), _d) : go.GoUInt);
var y = (t[(_i : go.GoInt)] * (@:checkr _m ?? throw "null pointer dereference")._m0inv : go.GoUInt);
var _c2 = (go._internal.crypto.internal.bigmod.Bigmod__addmulvvw1536._addMulVVW1536(go.Go.pointer(t[(_i : go.GoInt)]), go.Go.pointer(_mLimbs[(0 : go.GoInt)]), y) : go.GoUInt);
{
                            var __tmp__ = go._internal.math.bits.Bits_add.add(_c1, _c2, _c);
                            t[((48 : go.GoInt) + _i : go.GoInt)] = @:tmpset0 __tmp__._0;
                            _c = @:tmpset0 __tmp__._1;
                        };
                        _i++;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L648"
                _x._reset((48 : go.GoInt))._limbs.__copyTo__((t.__slice__((48 : go.GoInt)) : go.Slice<go.GoUInt>));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L649"
                _x._maybeSubtractModulus((_c : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice), _m);
            } else if (__value__ == ((64 : go.GoInt))) {
                {};
                var t = (new go.Slice<go.GoUInt>((128 : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt>);
                var _c:go.GoUInt = (0 : go.GoUInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L655"
                {
                    var _i = (0 : go.GoInt);
                    while ((_i < (64 : go.GoInt) : Bool)) {
                        var _d = (_bLimbs[(_i : go.GoInt)] : go.GoUInt);
var _c1 = (go._internal.crypto.internal.bigmod.Bigmod__addmulvvw2048._addMulVVW2048(go.Go.pointer(t[(_i : go.GoInt)]), go.Go.pointer(_aLimbs[(0 : go.GoInt)]), _d) : go.GoUInt);
var y = (t[(_i : go.GoInt)] * (@:checkr _m ?? throw "null pointer dereference")._m0inv : go.GoUInt);
var _c2 = (go._internal.crypto.internal.bigmod.Bigmod__addmulvvw2048._addMulVVW2048(go.Go.pointer(t[(_i : go.GoInt)]), go.Go.pointer(_mLimbs[(0 : go.GoInt)]), y) : go.GoUInt);
{
                            var __tmp__ = go._internal.math.bits.Bits_add.add(_c1, _c2, _c);
                            t[((64 : go.GoInt) + _i : go.GoInt)] = @:tmpset0 __tmp__._0;
                            _c = @:tmpset0 __tmp__._1;
                        };
                        _i++;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L662"
                _x._reset((64 : go.GoInt))._limbs.__copyTo__((t.__slice__((64 : go.GoInt)) : go.Slice<go.GoUInt>));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L663"
                _x._maybeSubtractModulus((_c : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice), _m);
            } else {
                var t = (new go.Slice<go.GoUInt>((0 : go.GoInt).toBasic(), (128 : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L561"
                if ((t.capacity < (_n * (2 : go.GoInt) : go.GoInt) : Bool)) {
                    t = (new go.Slice<go.GoUInt>((0 : go.GoInt).toBasic(), (_n * (2 : go.GoInt) : go.GoInt)).__setNumber32__() : go.Slice<go.GoUInt>);
                };
                t = (t.__slice__(0, (_n * (2 : go.GoInt) : go.GoInt)) : go.Slice<go.GoUInt>);
                var _c:go.GoUInt = (0 : go.GoUInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L571"
                {
                    var _i = (0 : go.GoInt);
                    while ((_i < _n : Bool)) {
                        t[(_n + _i : go.GoInt)];
var _d = (_bLimbs[(_i : go.GoInt)] : go.GoUInt);
var _c1 = (go._internal.crypto.internal.bigmod.Bigmod__addmulvvw._addMulVVW((t.__slice__(_i, (_n + _i : go.GoInt)) : go.Slice<go.GoUInt>), _aLimbs, _d) : go.GoUInt);
var y = (t[(_i : go.GoInt)] * (@:checkr _m ?? throw "null pointer dereference")._m0inv : go.GoUInt);
var _c2 = (go._internal.crypto.internal.bigmod.Bigmod__addmulvvw._addMulVVW((t.__slice__(_i, (_n + _i : go.GoInt)) : go.Slice<go.GoUInt>), _mLimbs, y) : go.GoUInt);
{
                            var __tmp__ = go._internal.math.bits.Bits_add.add(_c1, _c2, _c);
                            t[(_n + _i : go.GoInt)] = @:tmpset0 __tmp__._0;
                            _c = @:tmpset0 __tmp__._1;
                        };
                        _i++;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L616"
                _x._reset(_n)._limbs.__copyTo__((t.__slice__(_n) : go.Slice<go.GoUInt>));
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L617"
                _x._maybeSubtractModulus((_c : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice), _m);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L666"
        return _x;
    }
    @:keep
    @:tdfield
    static public function _montgomeryReduction( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        var _one = go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat().expandFor(_m);
        (@:checkr _one ?? throw "null pointer dereference")._limbs[(0 : go.GoInt)] = (1u32 : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L543"
        return _x._montgomeryMul(_x, _one, _m);
    }
    @:keep
    @:tdfield
    static public function _montgomeryRepresentation( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L530"
        return _x._montgomeryMul(_x, (@:checkr _m ?? throw "null pointer dereference")._rr, _m);
    }
    @:keep
    @:tdfield
    static public function add( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _y:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        var _overflow = (_x._add(_y) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L516"
        _x._maybeSubtractModulus((_overflow : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice), _m);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L517"
        return _x;
    }
    @:keep
    @:tdfield
    static public function sub( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _y:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        var _underflow = (_x._sub(_y) : go.GoUInt);
        var _t = go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat()._set(_x);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L505"
        _t._add((@:checkr _m ?? throw "null pointer dereference")._nat);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L506"
        _x._assign((_underflow : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice), _t);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L507"
        return _x;
    }
    @:keep
    @:tdfield
    static public function _maybeSubtractModulus( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _always:go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):Void {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        var _t = go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat()._set(_x);
        var _underflow = (_t._sub((@:checkr _m ?? throw "null pointer dereference")._nat) : go.GoUInt);
        var _keep = (go._internal.crypto.internal.bigmod.Bigmod__not._not((_underflow : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice)) | (_always : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice) : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L494"
        _x._assign(_keep, _t);
    }
    @:keep
    @:tdfield
    static public function _resetFor( _out:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> {
        @:recv var _out:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _out;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L476"
        return _out._reset(((@:checkr (@:checkr _m ?? throw "null pointer dereference")._nat ?? throw "null pointer dereference")._limbs.length));
    }
    @:keep
    @:tdfield
    static public function expandFor( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L469"
        return _x._expand(((@:checkr (@:checkr _m ?? throw "null pointer dereference")._nat ?? throw "null pointer dereference")._limbs.length));
    }
    @:keep
    @:tdfield
    static public function mod( _out:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> {
        @:recv var _out:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _out;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L440"
        _out._resetFor(_m);
        var _i = (((@:checkr _x ?? throw "null pointer dereference")._limbs.length) - (1 : go.GoInt) : go.GoInt);
        var _start = (((@:checkr (@:checkr _m ?? throw "null pointer dereference")._nat ?? throw "null pointer dereference")._limbs.length) - (2 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L450"
        if ((_i < _start : Bool)) {
            _start = _i;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L453"
        {
            var _j = (_start : go.GoInt);
            while ((_j >= (0 : go.GoInt) : Bool)) {
                (@:checkr _out ?? throw "null pointer dereference")._limbs[(_j : go.GoInt)] = (@:checkr _x ?? throw "null pointer dereference")._limbs[(_i : go.GoInt)];
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L455"
                _i--;
                _j--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L458"
        while ((_i >= (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L459"
            _out._shiftIn((@:checkr _x ?? throw "null pointer dereference")._limbs[(_i : go.GoInt)], _m);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L460"
            _i--;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L462"
        return _out;
    }
    @:keep
    @:tdfield
    static public function _shiftIn( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _y:go.GoUInt, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        var _d = go._internal.crypto.internal.bigmod.Bigmod_newnat.newNat()._resetFor(_m);
        var _size = ((@:checkr (@:checkr _m ?? throw "null pointer dereference")._nat ?? throw "null pointer dereference")._limbs.length : go.GoInt);
        var _xLimbs = ((@:checkr _x ?? throw "null pointer dereference")._limbs.__slice__(0, _size) : go.Slice<go.GoUInt>);
        var _dLimbs = ((@:checkr _d ?? throw "null pointer dereference")._limbs.__slice__(0, _size) : go.Slice<go.GoUInt>);
        var _mLimbs = ((@:checkr (@:checkr _m ?? throw "null pointer dereference")._nat ?? throw "null pointer dereference")._limbs.__slice__(0, _size) : go.Slice<go.GoUInt>);
        var _needSubtraction = (0u32 : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L417"
        {
            var _i = (31 : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                var _carry = (((_y >> _i : go.GoUInt)) & (1u32 : go.GoUInt) : go.GoUInt);
var _borrow:go.GoUInt = (0 : go.GoUInt);
var _mask = (go._internal.crypto.internal.bigmod.Bigmod__ctmask._ctMask(_needSubtraction) : go.GoUInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L421"
                {
                    var _i = (0 : go.GoInt);
                    while ((_i < _size : Bool)) {
                        var _l = (_xLimbs[(_i : go.GoInt)] ^ ((_mask & ((_xLimbs[(_i : go.GoInt)] ^ _dLimbs[(_i : go.GoInt)] : go.GoUInt)) : go.GoUInt)) : go.GoUInt);
{
                            var __tmp__ = go._internal.math.bits.Bits_add.add(_l, _l, _carry);
                            _xLimbs[(_i : go.GoInt)] = @:tmpset0 __tmp__._0;
                            _carry = @:tmpset0 __tmp__._1;
                        };
{
                            var __tmp__ = go._internal.math.bits.Bits_sub.sub(_xLimbs[(_i : go.GoInt)], _mLimbs[(_i : go.GoInt)], _borrow);
                            _dLimbs[(_i : go.GoInt)] = @:tmpset0 __tmp__._0;
                            _borrow = @:tmpset0 __tmp__._1;
                        };
                        _i++;
                    };
                };
_needSubtraction = (go._internal.crypto.internal.bigmod.Bigmod__not._not((_borrow : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice)) | (_carry : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice) : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice);
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L431"
        return _x._assign(_needSubtraction, _d);
    }
    @:keep
    @:tdfield
    static public function _sub( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _y:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>):go.GoUInt {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        var _c = (0 : go.GoUInt);
        var _size = ((@:checkr _x ?? throw "null pointer dereference")._limbs.length : go.GoInt);
        var _xLimbs = ((@:checkr _x ?? throw "null pointer dereference")._limbs.__slice__(0, _size) : go.Slice<go.GoUInt>);
        var _yLimbs = ((@:checkr _y ?? throw "null pointer dereference")._limbs.__slice__(0, _size) : go.Slice<go.GoUInt>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L295"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _size : Bool)) {
                {
                    var __tmp__ = go._internal.math.bits.Bits_sub.sub(_xLimbs[(_i : go.GoInt)], _yLimbs[(_i : go.GoInt)], _c);
                    _xLimbs[(_i : go.GoInt)] = @:tmpset0 __tmp__._0;
                    _c = @:tmpset0 __tmp__._1;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L298"
        return _c;
    }
    @:keep
    @:tdfield
    static public function _add( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _y:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>):go.GoUInt {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        var _c = (0 : go.GoUInt);
        var _size = ((@:checkr _x ?? throw "null pointer dereference")._limbs.length : go.GoInt);
        var _xLimbs = ((@:checkr _x ?? throw "null pointer dereference")._limbs.__slice__(0, _size) : go.Slice<go.GoUInt>);
        var _yLimbs = ((@:checkr _y ?? throw "null pointer dereference")._limbs.__slice__(0, _size) : go.Slice<go.GoUInt>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L280"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _size : Bool)) {
                {
                    var __tmp__ = go._internal.math.bits.Bits_add.add(_xLimbs[(_i : go.GoInt)], _yLimbs[(_i : go.GoInt)], _c);
                    _xLimbs[(_i : go.GoInt)] = @:tmpset0 __tmp__._0;
                    _c = @:tmpset0 __tmp__._1;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L283"
        return _c;
    }
    @:keep
    @:tdfield
    static public function _assign( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _on:go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice, _y:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        var _size = ((@:checkr _x ?? throw "null pointer dereference")._limbs.length : go.GoInt);
        var _xLimbs = ((@:checkr _x ?? throw "null pointer dereference")._limbs.__slice__(0, _size) : go.Slice<go.GoUInt>);
        var _yLimbs = ((@:checkr _y ?? throw "null pointer dereference")._limbs.__slice__(0, _size) : go.Slice<go.GoUInt>);
        var _mask = (go._internal.crypto.internal.bigmod.Bigmod__ctmask._ctMask(_on) : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L265"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _size : Bool)) {
                _xLimbs[(_i : go.GoInt)] = (_xLimbs[(_i : go.GoInt)] ^ ((_mask & ((_xLimbs[(_i : go.GoInt)] ^ _yLimbs[(_i : go.GoInt)] : go.GoUInt)) : go.GoUInt)) : go.GoUInt);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L268"
        return _x;
    }
    @:keep
    @:tdfield
    static public function _cmpGeq( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _y:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>):go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        var _size = ((@:checkr _x ?? throw "null pointer dereference")._limbs.length : go.GoInt);
        var _xLimbs = ((@:checkr _x ?? throw "null pointer dereference")._limbs.__slice__(0, _size) : go.Slice<go.GoUInt>);
        var _yLimbs = ((@:checkr _y ?? throw "null pointer dereference")._limbs.__slice__(0, _size) : go.Slice<go.GoUInt>);
        var _c:go.GoUInt = (0 : go.GoUInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L247"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _size : Bool)) {
                {
                    var __tmp__ = go._internal.math.bits.Bits_sub.sub(_xLimbs[(_i : go.GoInt)], _yLimbs[(_i : go.GoInt)], _c);
                    _c = @:tmpset0 __tmp__._1;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L252"
        return go._internal.crypto.internal.bigmod.Bigmod__not._not((_c : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice));
    }
    @:keep
    @:tdfield
    static public function isZero( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>):go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        var _size = ((@:checkr _x ?? throw "null pointer dereference")._limbs.length : go.GoInt);
        var _xLimbs = ((@:checkr _x ?? throw "null pointer dereference")._limbs.__slice__(0, _size) : go.Slice<go.GoUInt>);
        var _zero = (1u32 : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L231"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _size : Bool)) {
                _zero = (_zero & (go._internal.crypto.internal.bigmod.Bigmod__cteq._ctEq(_xLimbs[(_i : go.GoInt)], (0u32 : go.GoUInt))) : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L234"
        return _zero;
    }
    @:keep
    @:tdfield
    static public function equal( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _y:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>):go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        var _size = ((@:checkr _x ?? throw "null pointer dereference")._limbs.length : go.GoInt);
        var _xLimbs = ((@:checkr _x ?? throw "null pointer dereference")._limbs.__slice__(0, _size) : go.Slice<go.GoUInt>);
        var _yLimbs = ((@:checkr _y ?? throw "null pointer dereference")._limbs.__slice__(0, _size) : go.Slice<go.GoUInt>);
        var _equal = (1u32 : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L218"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _size : Bool)) {
                _equal = (_equal & (go._internal.crypto.internal.bigmod.Bigmod__cteq._ctEq(_xLimbs[(_i : go.GoInt)], _yLimbs[(_i : go.GoInt)])) : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice);
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L221"
        return _equal;
    }
    @:keep
    @:tdfield
    static public function _setBytes( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _b:go.Slice<go.GoUInt8>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Error {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L191"
        _x._resetFor(_m);
        var __tv0 = (_b.length : go.GoInt), __tv1 = (0 : go.GoInt);
var _k = __tv1, _i = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L193"
        while (((_k < ((@:checkr _x ?? throw "null pointer dereference")._limbs.length) : Bool) && (_i >= (4 : go.GoInt) : Bool) : Bool)) {
            (@:checkr _x ?? throw "null pointer dereference")._limbs[(_k : go.GoInt)] = go._internal.crypto.internal.bigmod.Bigmod__bigendianuint._bigEndianUint((_b.__slice__((_i - (4 : go.GoInt) : go.GoInt), _i) : go.Slice<go.GoUInt8>));
            _i = (_i - ((4 : go.GoInt)) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L196"
            _k++;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L198"
        {
            var _s = (0 : go.GoInt);
            while ((((_s < (32 : go.GoInt) : Bool) && (_k < ((@:checkr _x ?? throw "null pointer dereference")._limbs.length) : Bool) : Bool) && (_i > (0 : go.GoInt) : Bool) : Bool)) {
                (@:checkr _x ?? throw "null pointer dereference")._limbs[(_k : go.GoInt)] = ((@:checkr _x ?? throw "null pointer dereference")._limbs[(_k : go.GoInt)] | (((_b[(_i - (1 : go.GoInt) : go.GoInt)] : go.GoUInt) << _s : go.GoUInt)) : go.GoUInt);
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L200"
                _i--;
                _s = (_s + ((8 : go.GoInt)) : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L202"
        if ((_i > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L203"
            return go._internal.errors.Errors_new_.new_(("input overflows the modulus size" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L205"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function setOverflowingBytes( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _b:go.Slice<go.GoUInt8>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):{ var _0 : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>; var _1 : go.Error; } {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L170"
        {
            var _err = (_x._setBytes(_b, _m) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L171"
                return { _0 : null, _1 : _err };
            };
        };
        var _leading = ((32 : go.GoInt) - go._internal.crypto.internal.bigmod.Bigmod__bitlen._bitLen((@:checkr _x ?? throw "null pointer dereference")._limbs[(((@:checkr _x ?? throw "null pointer dereference")._limbs.length) - (1 : go.GoInt) : go.GoInt)]) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L174"
        if ((_leading < (@:checkr _m ?? throw "null pointer dereference")._leading : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L175"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("input overflows the modulus size" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L177"
        _x._maybeSubtractModulus((0u32 : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice), _m);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L178"
        return { _0 : _x, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function setBytes( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _b:go.Slice<go.GoUInt8>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):{ var _0 : go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>; var _1 : go.Error; } {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L155"
        {
            var _err = (_x._setBytes(_b, _m) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L156"
                return { _0 : null, _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L158"
        if (_x._cmpGeq((@:checkr _m ?? throw "null pointer dereference")._nat) == ((1u32 : go._internal.crypto.internal.bigmod.Bigmod_t_choice.T_choice))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L159"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("input overflows the modulus" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L161"
        return { _0 : _x, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function bytes( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _m:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_modulus.Modulus>):go.Slice<go.GoUInt8> {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        var _i = (_m.size() : go.GoInt);
        var _bytes = (new go.Slice<go.GoUInt8>((_i : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L134"
        if ((@:checkr _x ?? throw "null pointer dereference")._limbs != null) for (__0 => _limb in (@:checkr _x ?? throw "null pointer dereference")._limbs) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L135"
            {
                var _j = (0 : go.GoInt);
                while ((_j < (4 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L136"
                    _i--;
//"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L137"
                    if ((_i < (0 : go.GoInt) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L138"
                        if (_limb == ((0u32 : go.GoUInt))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L139"
                            break;
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L141"
                        throw new go.AnyInterface(("bigmod: modulus is smaller than nat" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                    };
_bytes[(_i : go.GoInt)] = (_limb : go.GoUInt8);
_limb = (_limb >> ((8i64 : go.GoUInt64)) : go.GoUInt);
                    _j++;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L147"
        return _bytes;
    }
    @:keep
    @:tdfield
    static public function _setBig( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _n:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        var _limbs = _n.bits();
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L120"
        _x._reset((_limbs.length));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L121"
        if (_limbs != null) for (_i => _ in _limbs) {
            (@:checkr _x ?? throw "null pointer dereference")._limbs[(_i : go.GoInt)] = (_limbs[(_i : go.GoInt)] : go.GoUInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L124"
        return _x;
    }
    @:keep
    @:tdfield
    static public function _set( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _y:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L109"
        _x._reset(((@:checkr _y ?? throw "null pointer dereference")._limbs.length));
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L110"
        (@:checkr _x ?? throw "null pointer dereference")._limbs.__copyTo__((@:checkr _y ?? throw "null pointer dereference")._limbs);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L111"
        return _x;
    }
    @:keep
    @:tdfield
    static public function _reset( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _n:go.GoInt):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L96"
        if (((@:checkr _x ?? throw "null pointer dereference")._limbs.capacity < _n : Bool)) {
            (@:checkr _x ?? throw "null pointer dereference")._limbs = (new go.Slice<go.GoUInt>((_n : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L98"
            return _x;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L100"
        if ((@:checkr _x ?? throw "null pointer dereference")._limbs != null) for (_i => _ in (@:checkr _x ?? throw "null pointer dereference")._limbs) {
            (@:checkr _x ?? throw "null pointer dereference")._limbs[(_i : go.GoInt)] = (0u32 : go.GoUInt);
        };
        (@:checkr _x ?? throw "null pointer dereference")._limbs = ((@:checkr _x ?? throw "null pointer dereference")._limbs.__slice__(0, _n) : go.Slice<go.GoUInt>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L104"
        return _x;
    }
    @:keep
    @:tdfield
    static public function _expand( _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat>, _n:go.GoInt):go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> {
        @:recv var _x:go.Ref<go._internal.crypto.internal.bigmod.Bigmod_nat.Nat> = _x;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L77"
        if ((((@:checkr _x ?? throw "null pointer dereference")._limbs.length) > _n : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L78"
            throw new go.AnyInterface(("bigmod: internal error: shrinking nat" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L80"
        if (((@:checkr _x ?? throw "null pointer dereference")._limbs.capacity < _n : Bool)) {
            var _newLimbs = (new go.Slice<go.GoUInt>((_n : go.GoInt).toBasic(), 0).__setNumber32__() : go.Slice<go.GoUInt>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L82"
            _newLimbs.__copyTo__((@:checkr _x ?? throw "null pointer dereference")._limbs);
            (@:checkr _x ?? throw "null pointer dereference")._limbs = _newLimbs;
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L84"
            return _x;
        };
        var _extraLimbs = ((@:checkr _x ?? throw "null pointer dereference")._limbs.__slice__(((@:checkr _x ?? throw "null pointer dereference")._limbs.length), _n) : go.Slice<go.GoUInt>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L87"
        if (_extraLimbs != null) for (_i => _ in _extraLimbs) {
            _extraLimbs[(_i : go.GoInt)] = (0u32 : go.GoUInt);
        };
        (@:checkr _x ?? throw "null pointer dereference")._limbs = ((@:checkr _x ?? throw "null pointer dereference")._limbs.__slice__(0, _n) : go.Slice<go.GoUInt>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/internal/bigmod/nat.go#L91"
        return _x;
    }
}
