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
class Rat_asInterface {
    @:keep
    public dynamic function unmarshalText(_text:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.unmarshalText(_text);
    @:keep
    public dynamic function marshalText():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.marshalText();
    @:keep
    public dynamic function gobDecode(_buf:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.gobDecode(_buf);
    @:keep
    public dynamic function gobEncode():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.gobEncode();
    @:keep
    public dynamic function floatString(_prec:go.GoInt):go.GoString return @:_0 __self__.value.floatString(_prec);
    @:keep
    public dynamic function ratString():go.GoString return @:_0 __self__.value.ratString();
    @:keep
    public dynamic function _marshal():go.Slice<go.GoUInt8> return @:_0 __self__.value._marshal();
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:keep
    public dynamic function setString(_s:go.GoString):{ var _0 : go.Ref<go._internal.math.big.Big_rat.Rat>; var _1 : Bool; } return @:_0 __self__.value.setString(_s);
    @:keep
    public dynamic function scan(_s:go._internal.fmt.Fmt_scanstate.ScanState, _ch:go.GoInt32):go.Error return @:_0 __self__.value.scan(_s, _ch);
    @:keep
    public dynamic function quo(_x:go.Ref<go._internal.math.big.Big_rat.Rat>, _y:go.Ref<go._internal.math.big.Big_rat.Rat>):go.Ref<go._internal.math.big.Big_rat.Rat> return @:_0 __self__.value.quo(_x, _y);
    @:keep
    public dynamic function mul(_x:go.Ref<go._internal.math.big.Big_rat.Rat>, _y:go.Ref<go._internal.math.big.Big_rat.Rat>):go.Ref<go._internal.math.big.Big_rat.Rat> return @:_0 __self__.value.mul(_x, _y);
    @:keep
    public dynamic function sub(_x:go.Ref<go._internal.math.big.Big_rat.Rat>, _y:go.Ref<go._internal.math.big.Big_rat.Rat>):go.Ref<go._internal.math.big.Big_rat.Rat> return @:_0 __self__.value.sub(_x, _y);
    @:keep
    public dynamic function add(_x:go.Ref<go._internal.math.big.Big_rat.Rat>, _y:go.Ref<go._internal.math.big.Big_rat.Rat>):go.Ref<go._internal.math.big.Big_rat.Rat> return @:_0 __self__.value.add(_x, _y);
    @:keep
    public dynamic function cmp(_y:go.Ref<go._internal.math.big.Big_rat.Rat>):go.GoInt return @:_0 __self__.value.cmp(_y);
    @:keep
    public dynamic function _norm():go.Ref<go._internal.math.big.Big_rat.Rat> return @:_0 __self__.value._norm();
    @:keep
    public dynamic function denom():go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.denom();
    @:keep
    public dynamic function num():go.Ref<go._internal.math.big.Big_int_.Int_> return @:_0 __self__.value.num();
    @:keep
    public dynamic function isInt():Bool return @:_0 __self__.value.isInt();
    @:keep
    public dynamic function sign():go.GoInt return @:_0 __self__.value.sign();
    @:keep
    public dynamic function inv(_x:go.Ref<go._internal.math.big.Big_rat.Rat>):go.Ref<go._internal.math.big.Big_rat.Rat> return @:_0 __self__.value.inv(_x);
    @:keep
    public dynamic function neg(_x:go.Ref<go._internal.math.big.Big_rat.Rat>):go.Ref<go._internal.math.big.Big_rat.Rat> return @:_0 __self__.value.neg(_x);
    @:keep
    public dynamic function abs(_x:go.Ref<go._internal.math.big.Big_rat.Rat>):go.Ref<go._internal.math.big.Big_rat.Rat> return @:_0 __self__.value.abs(_x);
    @:keep
    public dynamic function set(_x:go.Ref<go._internal.math.big.Big_rat.Rat>):go.Ref<go._internal.math.big.Big_rat.Rat> return @:_0 __self__.value.set(_x);
    @:keep
    public dynamic function setUint64(_x:go.GoUInt64):go.Ref<go._internal.math.big.Big_rat.Rat> return @:_0 __self__.value.setUint64(_x);
    @:keep
    public dynamic function setInt64(_x:go.GoInt64):go.Ref<go._internal.math.big.Big_rat.Rat> return @:_0 __self__.value.setInt64(_x);
    @:keep
    public dynamic function setInt(_x:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_rat.Rat> return @:_0 __self__.value.setInt(_x);
    @:keep
    public dynamic function setFrac64(_a:go.GoInt64, _b:go.GoInt64):go.Ref<go._internal.math.big.Big_rat.Rat> return @:_0 __self__.value.setFrac64(_a, _b);
    @:keep
    public dynamic function setFrac(_a:go.Ref<go._internal.math.big.Big_int_.Int_>, _b:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_rat.Rat> return @:_0 __self__.value.setFrac(_a, _b);
    @:keep
    public dynamic function float64():{ var _0 : go.GoFloat64; var _1 : Bool; } return @:_0 __self__.value.float64();
    @:keep
    public dynamic function float32():{ var _0 : go.GoFloat32; var _1 : Bool; } return @:_0 __self__.value.float32();
    @:keep
    public dynamic function setFloat64(_f:go.GoFloat64):go.Ref<go._internal.math.big.Big_rat.Rat> return @:_0 __self__.value.setFloat64(_f);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.math.big.Big_ratpointer.RatPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
