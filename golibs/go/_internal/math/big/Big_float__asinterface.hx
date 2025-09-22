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
class Float__asInterface {
    @:keep
    public dynamic function _sqrtInverse(_x:go.Ref<go._internal.math.big.Big_float_.Float_>):Void @:_0 __self__.value._sqrtInverse(_x);
    @:keep
    public dynamic function sqrt(_x:go.Ref<go._internal.math.big.Big_float_.Float_>):go.Ref<go._internal.math.big.Big_float_.Float_> return @:_0 __self__.value.sqrt(_x);
    @:keep
    public dynamic function format(_s:go._internal.fmt.Fmt_state.State, _format:go.GoInt32):Void @:_0 __self__.value.format(_s, _format);
    @:keep
    public dynamic function _fmtP(_buf:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return @:_0 __self__.value._fmtP(_buf);
    @:keep
    public dynamic function _fmtX(_buf:go.Slice<go.GoUInt8>, _prec:go.GoInt):go.Slice<go.GoUInt8> return @:_0 __self__.value._fmtX(_buf, _prec);
    @:keep
    public dynamic function _fmtB(_buf:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return @:_0 __self__.value._fmtB(_buf);
    @:keep
    public dynamic function append(_buf:go.Slice<go.GoUInt8>, _fmt:go.GoUInt8, _prec:go.GoInt):go.Slice<go.GoUInt8> return @:_0 __self__.value.append(_buf, _fmt, _prec);
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:keep
    public dynamic function text(_format:go.GoUInt8, _prec:go.GoInt):go.GoString return @:_0 __self__.value.text(_format, _prec);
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
    public dynamic function parse(_s:go.GoString, _base:go.GoInt):{ var _0 : go.Ref<go._internal.math.big.Big_float_.Float_>; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value.parse(_s, _base);
    @:keep
    public dynamic function _pow5(_n:go.GoUInt64):go.Ref<go._internal.math.big.Big_float_.Float_> return @:_0 __self__.value._pow5(_n);
    @:keep
    public dynamic function _scan(_r:go._internal.io.Io_bytescanner.ByteScanner, _base:go.GoInt):{ var _0 : go.Ref<go._internal.math.big.Big_float_.Float_>; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value._scan(_r, _base);
    @:keep
    public dynamic function setString(_s:go.GoString):{ var _0 : go.Ref<go._internal.math.big.Big_float_.Float_>; var _1 : Bool; } return @:_0 __self__.value.setString(_s);
    @:keep
    public dynamic function _ord():go.GoInt return @:_0 __self__.value._ord();
    @:keep
    public dynamic function cmp(_y:go.Ref<go._internal.math.big.Big_float_.Float_>):go.GoInt return @:_0 __self__.value.cmp(_y);
    @:keep
    public dynamic function quo(_x:go.Ref<go._internal.math.big.Big_float_.Float_>, _y:go.Ref<go._internal.math.big.Big_float_.Float_>):go.Ref<go._internal.math.big.Big_float_.Float_> return @:_0 __self__.value.quo(_x, _y);
    @:keep
    public dynamic function mul(_x:go.Ref<go._internal.math.big.Big_float_.Float_>, _y:go.Ref<go._internal.math.big.Big_float_.Float_>):go.Ref<go._internal.math.big.Big_float_.Float_> return @:_0 __self__.value.mul(_x, _y);
    @:keep
    public dynamic function sub(_x:go.Ref<go._internal.math.big.Big_float_.Float_>, _y:go.Ref<go._internal.math.big.Big_float_.Float_>):go.Ref<go._internal.math.big.Big_float_.Float_> return @:_0 __self__.value.sub(_x, _y);
    @:keep
    public dynamic function add(_x:go.Ref<go._internal.math.big.Big_float_.Float_>, _y:go.Ref<go._internal.math.big.Big_float_.Float_>):go.Ref<go._internal.math.big.Big_float_.Float_> return @:_0 __self__.value.add(_x, _y);
    @:keep
    public dynamic function _ucmp(_y:go.Ref<go._internal.math.big.Big_float_.Float_>):go.GoInt return @:_0 __self__.value._ucmp(_y);
    @:keep
    public dynamic function _uquo(_x:go.Ref<go._internal.math.big.Big_float_.Float_>, _y:go.Ref<go._internal.math.big.Big_float_.Float_>):Void @:_0 __self__.value._uquo(_x, _y);
    @:keep
    public dynamic function _umul(_x:go.Ref<go._internal.math.big.Big_float_.Float_>, _y:go.Ref<go._internal.math.big.Big_float_.Float_>):Void @:_0 __self__.value._umul(_x, _y);
    @:keep
    public dynamic function _usub(_x:go.Ref<go._internal.math.big.Big_float_.Float_>, _y:go.Ref<go._internal.math.big.Big_float_.Float_>):Void @:_0 __self__.value._usub(_x, _y);
    @:keep
    public dynamic function _uadd(_x:go.Ref<go._internal.math.big.Big_float_.Float_>, _y:go.Ref<go._internal.math.big.Big_float_.Float_>):Void @:_0 __self__.value._uadd(_x, _y);
    @:keep
    public dynamic function neg(_x:go.Ref<go._internal.math.big.Big_float_.Float_>):go.Ref<go._internal.math.big.Big_float_.Float_> return @:_0 __self__.value.neg(_x);
    @:keep
    public dynamic function abs(_x:go.Ref<go._internal.math.big.Big_float_.Float_>):go.Ref<go._internal.math.big.Big_float_.Float_> return @:_0 __self__.value.abs(_x);
    @:keep
    public dynamic function rat(_z:go.Ref<go._internal.math.big.Big_rat.Rat>):{ var _0 : go.Ref<go._internal.math.big.Big_rat.Rat>; var _1 : go._internal.math.big.Big_accuracy.Accuracy; } return @:_0 __self__.value.rat(_z);
    @:keep
    public dynamic function int_(_z:go.Ref<go._internal.math.big.Big_int_.Int_>):{ var _0 : go.Ref<go._internal.math.big.Big_int_.Int_>; var _1 : go._internal.math.big.Big_accuracy.Accuracy; } return @:_0 __self__.value.int_(_z);
    @:keep
    public dynamic function float64():{ var _0 : go.GoFloat64; var _1 : go._internal.math.big.Big_accuracy.Accuracy; } return @:_0 __self__.value.float64();
    @:keep
    public dynamic function float32():{ var _0 : go.GoFloat32; var _1 : go._internal.math.big.Big_accuracy.Accuracy; } return @:_0 __self__.value.float32();
    @:keep
    public dynamic function int64():{ var _0 : go.GoInt64; var _1 : go._internal.math.big.Big_accuracy.Accuracy; } return @:_0 __self__.value.int64();
    @:keep
    public dynamic function uint64():{ var _0 : go.GoUInt64; var _1 : go._internal.math.big.Big_accuracy.Accuracy; } return @:_0 __self__.value.uint64();
    @:keep
    public dynamic function copy(_x:go.Ref<go._internal.math.big.Big_float_.Float_>):go.Ref<go._internal.math.big.Big_float_.Float_> return @:_0 __self__.value.copy(_x);
    @:keep
    public dynamic function set(_x:go.Ref<go._internal.math.big.Big_float_.Float_>):go.Ref<go._internal.math.big.Big_float_.Float_> return @:_0 __self__.value.set(_x);
    @:keep
    public dynamic function setInf(_signbit:Bool):go.Ref<go._internal.math.big.Big_float_.Float_> return @:_0 __self__.value.setInf(_signbit);
    @:keep
    public dynamic function setRat(_x:go.Ref<go._internal.math.big.Big_rat.Rat>):go.Ref<go._internal.math.big.Big_float_.Float_> return @:_0 __self__.value.setRat(_x);
    @:keep
    public dynamic function setInt(_x:go.Ref<go._internal.math.big.Big_int_.Int_>):go.Ref<go._internal.math.big.Big_float_.Float_> return @:_0 __self__.value.setInt(_x);
    @:keep
    public dynamic function setFloat64(_x:go.GoFloat64):go.Ref<go._internal.math.big.Big_float_.Float_> return @:_0 __self__.value.setFloat64(_x);
    @:keep
    public dynamic function setInt64(_x:go.GoInt64):go.Ref<go._internal.math.big.Big_float_.Float_> return @:_0 __self__.value.setInt64(_x);
    @:keep
    public dynamic function setUint64(_x:go.GoUInt64):go.Ref<go._internal.math.big.Big_float_.Float_> return @:_0 __self__.value.setUint64(_x);
    @:keep
    public dynamic function _setBits64(_neg:Bool, _x:go.GoUInt64):go.Ref<go._internal.math.big.Big_float_.Float_> return @:_0 __self__.value._setBits64(_neg, _x);
    @:keep
    public dynamic function _round(_sbit:go.GoUInt):Void @:_0 __self__.value._round(_sbit);
    @:keep
    public dynamic function _validate0():go.GoString return @:_0 __self__.value._validate0();
    @:keep
    public dynamic function _validate():Void @:_0 __self__.value._validate();
    @:keep
    public dynamic function isInt():Bool return @:_0 __self__.value.isInt();
    @:keep
    public dynamic function isInf():Bool return @:_0 __self__.value.isInf();
    @:keep
    public dynamic function signbit():Bool return @:_0 __self__.value.signbit();
    @:keep
    public dynamic function setMantExp(_mant:go.Ref<go._internal.math.big.Big_float_.Float_>, _exp:go.GoInt):go.Ref<go._internal.math.big.Big_float_.Float_> return @:_0 __self__.value.setMantExp(_mant, _exp);
    @:keep
    public dynamic function _setExpAndRound(_exp:go.GoInt64, _sbit:go.GoUInt):Void @:_0 __self__.value._setExpAndRound(_exp, _sbit);
    @:keep
    public dynamic function mantExp(_mant:go.Ref<go._internal.math.big.Big_float_.Float_>):go.GoInt return @:_0 __self__.value.mantExp(_mant);
    @:keep
    public dynamic function sign():go.GoInt return @:_0 __self__.value.sign();
    @:keep
    public dynamic function acc():go._internal.math.big.Big_accuracy.Accuracy return @:_0 __self__.value.acc();
    @:keep
    public dynamic function mode():go._internal.math.big.Big_roundingmode.RoundingMode return @:_0 __self__.value.mode();
    @:keep
    public dynamic function minPrec():go.GoUInt return @:_0 __self__.value.minPrec();
    @:keep
    public dynamic function prec():go.GoUInt return @:_0 __self__.value.prec();
    @:keep
    public dynamic function setMode(_mode:go._internal.math.big.Big_roundingmode.RoundingMode):go.Ref<go._internal.math.big.Big_float_.Float_> return @:_0 __self__.value.setMode(_mode);
    @:keep
    public dynamic function setPrec(_prec:go.GoUInt):go.Ref<go._internal.math.big.Big_float_.Float_> return @:_0 __self__.value.setPrec(_prec);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.math.big.Big_float_pointer.Float_Pointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
