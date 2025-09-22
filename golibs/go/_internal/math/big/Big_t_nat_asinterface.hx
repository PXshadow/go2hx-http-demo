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
class T_nat_asInterface {
    @:keep
    public dynamic function _probablyPrimeLucas():Bool return @:_0 __self__.value._probablyPrimeLucas();
    @:keep
    public dynamic function _probablyPrimeMillerRabin(_reps:go.GoInt, _force2:Bool):Bool return @:_0 __self__.value._probablyPrimeMillerRabin(_reps, _force2);
    @:keep
    public dynamic function _divRecursiveStep(_u:go._internal.math.big.Big_t_nat.T_nat, _v:go._internal.math.big.Big_t_nat.T_nat, _depth:go.GoInt, _tmp:go.Ref<go._internal.math.big.Big_t_nat.T_nat>, _temps:go.Slice<go.Ref<go._internal.math.big.Big_t_nat.T_nat>>):Void @:_0 __self__.value._divRecursiveStep(_u, _v, _depth, _tmp, _temps);
    @:keep
    public dynamic function _divRecursive(_u:go._internal.math.big.Big_t_nat.T_nat, _v:go._internal.math.big.Big_t_nat.T_nat):Void @:_0 __self__.value._divRecursive(_u, _v);
    @:keep
    public dynamic function _divBasic(_u:go._internal.math.big.Big_t_nat.T_nat, _v:go._internal.math.big.Big_t_nat.T_nat):Void @:_0 __self__.value._divBasic(_u, _v);
    @:keep
    public dynamic function _divLarge(_u:go._internal.math.big.Big_t_nat.T_nat, _uIn:go._internal.math.big.Big_t_nat.T_nat, _vIn:go._internal.math.big.Big_t_nat.T_nat):{ var _0 : go._internal.math.big.Big_t_nat.T_nat; var _1 : go._internal.math.big.Big_t_nat.T_nat; } return @:_0 __self__.value._divLarge(_u, _uIn, _vIn);
    @:keep
    public dynamic function _modW(_d:go._internal.math.big.Big_word.Word):go._internal.math.big.Big_word.Word return @:_0 __self__.value._modW(_d);
    @:keep
    public dynamic function _divW(_x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_word.Word):{ var _0 : go._internal.math.big.Big_t_nat.T_nat; var _1 : go._internal.math.big.Big_word.Word; } return @:_0 __self__.value._divW(_x, _y);
    @:keep
    public dynamic function _div(_z2:go._internal.math.big.Big_t_nat.T_nat, _u:go._internal.math.big.Big_t_nat.T_nat, _v:go._internal.math.big.Big_t_nat.T_nat):{ var _0 : go._internal.math.big.Big_t_nat.T_nat; var _1 : go._internal.math.big.Big_t_nat.T_nat; } return @:_0 __self__.value._div(_z2, _u, _v);
    @:keep
    public dynamic function _rem(_u:go._internal.math.big.Big_t_nat.T_nat, _v:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._rem(_u, _v);
    @:keep
    public dynamic function _expWW(_x:go._internal.math.big.Big_word.Word, _y:go._internal.math.big.Big_word.Word):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._expWW(_x, _y);
    @:keep
    public dynamic function _convertWords(_s:go.Slice<go.GoUInt8>, _b:go._internal.math.big.Big_word.Word, _ndigits:go.GoInt, _bb:go._internal.math.big.Big_word.Word, _table:go.Slice<go._internal.math.big.Big_t_divisor.T_divisor>):Void @:_0 __self__.value._convertWords(_s, _b, _ndigits, _bb, _table);
    @:keep
    public dynamic function _itoa(_neg:Bool, _base:go.GoInt):go.Slice<go.GoUInt8> return @:_0 __self__.value._itoa(_neg, _base);
    @:keep
    public dynamic function _utoa(_base:go.GoInt):go.Slice<go.GoUInt8> return @:_0 __self__.value._utoa(_base);
    @:keep
    public dynamic function _scan(_r:go._internal.io.Io_bytescanner.ByteScanner, _base:go.GoInt, _fracOk:Bool):{ var _0 : go._internal.math.big.Big_t_nat.T_nat; var _1 : go.GoInt; var _2 : go.GoInt; var _3 : go.Error; } return @:_0 __self__.value._scan(_r, _base, _fracOk);
    @:keep
    public dynamic function _subMod2N(_x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat, _n:go.GoUInt):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._subMod2N(_x, _y, _n);
    @:keep
    public dynamic function _sqrt(_x:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._sqrt(_x);
    @:keep
    public dynamic function _setBytes(_buf:go.Slice<go.GoUInt8>):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._setBytes(_buf);
    @:keep
    public dynamic function _bytes(_buf:go.Slice<go.GoUInt8>):go.GoInt return @:_0 __self__.value._bytes(_buf);
    @:keep
    public dynamic function _expNNMontgomery(_x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat, _m:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._expNNMontgomery(_x, _y, _m);
    @:keep
    public dynamic function _expNNWindowed(_x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat, _logM:go.GoUInt):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._expNNWindowed(_x, _y, _logM);
    @:keep
    public dynamic function _expNNMontgomeryEven(_x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat, _m:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._expNNMontgomeryEven(_x, _y, _m);
    @:keep
    public dynamic function _expNN(_x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat, _m:go._internal.math.big.Big_t_nat.T_nat, _slow:Bool):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._expNN(_x, _y, _m, _slow);
    @:keep
    public dynamic function _random(_rand:go.Ref<go._internal.math.rand.Rand_rand.Rand>, _limit:go._internal.math.big.Big_t_nat.T_nat, _n:go.GoInt):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._random(_rand, _limit, _n);
    @:keep
    public dynamic function _xor(_x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._xor(_x, _y);
    @:keep
    public dynamic function _or(_x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._or(_x, _y);
    @:keep
    public dynamic function _andNot(_x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._andNot(_x, _y);
    @:keep
    public dynamic function _trunc(_x:go._internal.math.big.Big_t_nat.T_nat, _n:go.GoUInt):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._trunc(_x, _n);
    @:keep
    public dynamic function _and(_x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._and(_x, _y);
    @:keep
    public dynamic function _sticky(_i:go.GoUInt):go.GoUInt return @:_0 __self__.value._sticky(_i);
    @:keep
    public dynamic function _bit(_i:go.GoUInt):go.GoUInt return @:_0 __self__.value._bit(_i);
    @:keep
    public dynamic function _setBit(_x:go._internal.math.big.Big_t_nat.T_nat, _i:go.GoUInt, _b:go.GoUInt):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._setBit(_x, _i, _b);
    @:keep
    public dynamic function _shr(_x:go._internal.math.big.Big_t_nat.T_nat, _s:go.GoUInt):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._shr(_x, _s);
    @:keep
    public dynamic function _shl(_x:go._internal.math.big.Big_t_nat.T_nat, _s:go.GoUInt):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._shl(_x, _s);
    @:keep
    public dynamic function _isPow2():{ var _0 : go.GoUInt; var _1 : Bool; } return @:_0 __self__.value._isPow2();
    @:keep
    public dynamic function _trailingZeroBits():go.GoUInt return @:_0 __self__.value._trailingZeroBits();
    @:keep
    public dynamic function _bitLen():go.GoInt return @:_0 __self__.value._bitLen();
    @:keep
    public dynamic function _mulRange(_a:go.GoUInt64, _b:go.GoUInt64):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._mulRange(_a, _b);
    @:keep
    public dynamic function _sqr(_x:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._sqr(_x);
    @:keep
    public dynamic function _mul(_x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._mul(_x, _y);
    @:keep
    public dynamic function _montgomery(_x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat, _m:go._internal.math.big.Big_t_nat.T_nat, _k:go._internal.math.big.Big_word.Word, _n:go.GoInt):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._montgomery(_x, _y, _m, _k, _n);
    @:keep
    public dynamic function _mulAddWW(_x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_word.Word, _r:go._internal.math.big.Big_word.Word):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._mulAddWW(_x, _y, _r);
    @:keep
    public dynamic function _cmp(_y:go._internal.math.big.Big_t_nat.T_nat):go.GoInt return @:_0 __self__.value._cmp(_y);
    @:keep
    public dynamic function _sub(_x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._sub(_x, _y);
    @:keep
    public dynamic function _add(_x:go._internal.math.big.Big_t_nat.T_nat, _y:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._add(_x, _y);
    @:keep
    public dynamic function _set(_x:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._set(_x);
    @:keep
    public dynamic function _setUint64(_x:go.GoUInt64):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._setUint64(_x);
    @:keep
    public dynamic function _setWord(_x:go._internal.math.big.Big_word.Word):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._setWord(_x);
    @:keep
    public dynamic function _make(_n:go.GoInt):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._make(_n);
    @:keep
    public dynamic function _norm():go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._norm();
    @:keep
    public dynamic function _clear():Void @:_0 __self__.value._clear();
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:keep
    public dynamic function _modInverse(_g:go._internal.math.big.Big_t_nat.T_nat, _n:go._internal.math.big.Big_t_nat.T_nat):go._internal.math.big.Big_t_nat.T_nat return @:_0 __self__.value._modInverse(_g, _n);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.math.big.Big_t_natpointer.T_natPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
