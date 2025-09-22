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
class Int__asInterface {
    @:keep
    public dynamic function _scaleDenom(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _f:go._internal.math.big.Big_t_nat.T_nat):Void @:_0 __self__.value._scaleDenom(_x, _f);
    @:keep
    public dynamic function probablyPrime(_n:go.GoInt):Bool return @:_0 __self__.value.probablyPrime(_n);
    @:keep
    public dynamic function unmarshalJSON(_text:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.unmarshalJSON(_text);
    @:keep
    public dynamic function marshalJSON():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.marshalJSON();
    @:keep
    public dynamic function unmarshalText(_text:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.unmarshalText(_text);
    @:keep
    public dynamic function marshalText():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.marshalText();
    @:keep
    public dynamic function gobDecode(_buf:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.gobDecode(_buf);
    @:keep
    public dynamic function gobEncode():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.gobEncode();
    @:keep
    public dynamic function scan(_s:go._internal.fmt.Fmt_scanstate.ScanState, _ch:go.GoInt32):go.Error return @:_0 __self__.value.scan(_s, _ch);
    @:keep
    public dynamic function _scan(_r:go._internal.io.Io_bytescanner.ByteScanner, _base:go.GoInt):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value._scan(_r, _base);
    @:keep
    public dynamic function format(_s:go._internal.fmt.Fmt_state.State, _ch:go.GoInt32):Void @:_0 __self__.value.format(_s, _ch);
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:keep
    public dynamic function append(_buf:go.Slice<go.GoUInt8>, _base:go.GoInt):go.Slice<go.GoUInt8> return @:_0 __self__.value.append(_buf, _base);
    @:keep
    public dynamic function text(_base:go.GoInt):go.GoString return @:_0 __self__.value.text(_base);
    @:keep
    public dynamic function sqrt(_x:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.sqrt(_x);
    @:keep
    public dynamic function not(_x:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.not(_x);
    @:keep
    public dynamic function xor(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.xor(_x, _y);
    @:keep
    public dynamic function or(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.or(_x, _y);
    @:keep
    public dynamic function andNot(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.andNot(_x, _y);
    @:keep
    public dynamic function and(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.and(_x, _y);
    @:keep
    public dynamic function setBit(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _i:go.GoInt, _b:go.GoUInt):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.setBit(_x, _i, _b);
    @:keep
    public dynamic function bit(_i:go.GoInt):go.GoUInt return @:_0 __self__.value.bit(_i);
    @:keep
    public dynamic function rsh(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _n:go.GoUInt):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.rsh(_x, _n);
    @:keep
    public dynamic function lsh(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _n:go.GoUInt):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.lsh(_x, _n);
    @:keep
    public dynamic function modSqrt(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _p:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.modSqrt(_x, _p);
    @:keep
    public dynamic function _modSqrtTonelliShanks(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _p:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value._modSqrtTonelliShanks(_x, _p);
    @:keep
    public dynamic function _modSqrt5Mod8Prime(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _p:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value._modSqrt5Mod8Prime(_x, _p);
    @:keep
    public dynamic function _modSqrt3Mod4Prime(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _p:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value._modSqrt3Mod4Prime(_x, _p);
    @:keep
    public dynamic function modInverse(_g:go.Ref<go._internal.math.big.Big_int_.Int_>, _n:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.modInverse(_g, _n);
    @:keep
    public dynamic function rand(_rnd:go.Ref<go._internal.math.rand.Rand_rand.Rand>, _n:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.rand(_rnd, _n);
    @:keep
    public dynamic function _lehmerGCD(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>, _a:go.Ref<go._internal.math.big.Big_int_.Int_>, _b:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value._lehmerGCD(_x, _y, _a, _b);
    @:keep
    public dynamic function gCD(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>, _a:go.Ref<go._internal.math.big.Big_int_.Int_>, _b:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.gCD(_x, _y, _a, _b);
    @:keep
    public dynamic function _exp(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>, _m:go.Ref<go._internal.math.big.Big_int_.Int_>, _slow:Bool):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value._exp(_x, _y, _m, _slow);
    @:keep
    public dynamic function _expSlow(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>, _m:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value._expSlow(_x, _y, _m);
    @:keep
    public dynamic function exp(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>, _m:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.exp(_x, _y, _m);
    @:keep
    public dynamic function trailingZeroBits():go.GoUInt return @:_0 __self__.value.trailingZeroBits();
    @:keep
    public dynamic function bitLen():go.GoInt return @:_0 __self__.value.bitLen();
    @:keep
    public dynamic function fillBytes(_buf:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return @:_0 __self__.value.fillBytes(_buf);
    @:keep
    public dynamic function bytes():go.Slice<go.GoUInt8> return @:_0 __self__.value.bytes();
    @:keep
    public dynamic function setBytes(_buf:go.Slice<go.GoUInt8>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.setBytes(_buf);
    @:keep
    public dynamic function _setFromScanner(_r:go._internal.io.Io_bytescanner.ByteScanner, _base:go.GoInt):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : Bool; } return @:_0 __self__.value._setFromScanner(_r, _base);
    @:keep
    public dynamic function setString(_s:go.GoString, _base:go.GoInt):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : Bool; } return @:_0 __self__.value.setString(_s, _base);
    @:keep
    public dynamic function float64():{ var _0 : go.GoFloat64; var _1 : go._internal.math.big.Big_accuracy.Accuracy; } return @:_0 __self__.value.float64();
    @:keep
    public dynamic function isUint64():Bool return @:_0 __self__.value.isUint64();
    @:keep
    public dynamic function isInt64():Bool return @:_0 __self__.value.isInt64();
    @:keep
    public dynamic function uint64():go.GoUInt64 return @:_0 __self__.value.uint64();
    @:keep
    public dynamic function int64():go.GoInt64 return @:_0 __self__.value.int64();
    @:keep
    public dynamic function cmpAbs(_y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.GoInt return @:_0 __self__.value.cmpAbs(_y);
    @:keep
    public dynamic function cmp(_y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.GoInt return @:_0 __self__.value.cmp(_y);
    @:keep
    public dynamic function divMod(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>, _m:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:_0 __self__.value.divMod(_x, _y, _m);
    @:keep
    public dynamic function mod(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.mod(_x, _y);
    @:keep
    public dynamic function div(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.div(_x, _y);
    @:keep
    public dynamic function quoRem(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>, _r:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go.Ref<go._internal.math.big.Big_int_.Int_>; } return @:_0 __self__.value.quoRem(_x, _y, _r);
    @:keep
    public dynamic function rem(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.rem(_x, _y);
    @:keep
    public dynamic function quo(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.quo(_x, _y);
    @:keep
    public dynamic function binomial(_n:go.GoInt64, _k:go.GoInt64):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.binomial(_n, _k);
    @:keep
    public dynamic function mulRange(_a:go.GoInt64, _b:go.GoInt64):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.mulRange(_a, _b);
    @:keep
    public dynamic function mul(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.mul(_x, _y);
    @:keep
    public dynamic function sub(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.sub(_x, _y);
    @:keep
    public dynamic function add(_x:go.Ref<go._internal.math.big.Big_int_.Int_>, _y:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.add(_x, _y);
    @:keep
    public dynamic function neg(_x:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.neg(_x);
    @:keep
    public dynamic function abs(_x:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.abs(_x);
    @:keep
    public dynamic function setBits(_abs:go.Slice<go._internal.math.big.Big_word.Word>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.setBits(_abs);
    @:keep
    public dynamic function bits():go.Slice<go._internal.math.big.Big_word.Word> return @:_0 __self__.value.bits();
    @:keep
    public dynamic function set(_x:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.set(_x);
    @:keep
    public dynamic function setUint64(_x:go.GoUInt64):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.setUint64(_x);
    @:keep
    public dynamic function setInt64(_x:go.GoInt64):go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.setInt64(_x);
    @:keep
    public dynamic function sign():go.GoInt return @:_0 __self__.value.sign();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.math.big.Big_int_pointer.Int_Pointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
