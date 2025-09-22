package go._internal.fmt;
import go._internal.errors.Errors;
import go._internal.sort.Sort;
import go._internal.strconv.Strconv;
import go._internal.unicode.utf8.Utf8;
import go._internal.os.Os;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.internal.fmtsort.Fmtsort;
import go._internal.math.Math;
class T_pp_asInterface {
    @:keep
    public dynamic function _doPrintln(_a:go.Slice<go.AnyInterface>):Void @:_0 __self__.value._doPrintln(_a);
    @:keep
    public dynamic function _doPrint(_a:go.Slice<go.AnyInterface>):Void @:_0 __self__.value._doPrint(_a);
    @:keep
    public dynamic function _doPrintf(_format:go.GoString, _a:go.Slice<go.AnyInterface>):Void @:_0 __self__.value._doPrintf(_format, _a);
    @:keep
    public dynamic function _missingArg(_verb:go.GoInt32):Void @:_0 __self__.value._missingArg(_verb);
    @:keep
    public dynamic function _badArgNum(_verb:go.GoInt32):Void @:_0 __self__.value._badArgNum(_verb);
    @:keep
    public dynamic function _argNumber(_argNum:go.GoInt, _format:go.GoString, _i:go.GoInt, _numArgs:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : Bool; } return @:_0 __self__.value._argNumber(_argNum, _format, _i, _numArgs);
    @:keep
    public dynamic function _printValue(_value:go._internal.reflect.Reflect_value.Value, _verb:go.GoInt32, _depth:go.GoInt):Void @:_0 __self__.value._printValue(_value, _verb, _depth);
    @:keep
    public dynamic function _printArg(_arg:go.AnyInterface, _verb:go.GoInt32):Void @:_0 __self__.value._printArg(_arg, _verb);
    @:keep
    public dynamic function _handleMethods(_verb:go.GoInt32):Bool return @:_0 __self__.value._handleMethods(_verb);
    @:keep
    public dynamic function _catchPanic(_arg:go.AnyInterface, _verb:go.GoInt32, _method:go.GoString):Void @:_0 __self__.value._catchPanic(_arg, _verb, _method);
    @:keep
    public dynamic function _fmtPointer(_value:go._internal.reflect.Reflect_value.Value, _verb:go.GoInt32):Void @:_0 __self__.value._fmtPointer(_value, _verb);
    @:keep
    public dynamic function _fmtBytes(_v:go.Slice<go.GoUInt8>, _verb:go.GoInt32, _typeString:go.GoString):Void @:_0 __self__.value._fmtBytes(_v, _verb, _typeString);
    @:keep
    public dynamic function _fmtString(_v:go.GoString, _verb:go.GoInt32):Void @:_0 __self__.value._fmtString(_v, _verb);
    @:keep
    public dynamic function _fmtComplex(_v:go.GoComplex128, _size:go.GoInt, _verb:go.GoInt32):Void @:_0 __self__.value._fmtComplex(_v, _size, _verb);
    @:keep
    public dynamic function _fmtFloat(_v:go.GoFloat64, _size:go.GoInt, _verb:go.GoInt32):Void @:_0 __self__.value._fmtFloat(_v, _size, _verb);
    @:keep
    public dynamic function _fmtInteger(_v:go.GoUInt64, _isSigned:Bool, _verb:go.GoInt32):Void @:_0 __self__.value._fmtInteger(_v, _isSigned, _verb);
    @:keep
    public dynamic function _fmt0x64(_v:go.GoUInt64, _leading0x:Bool):Void @:_0 __self__.value._fmt0x64(_v, _leading0x);
    @:keep
    public dynamic function _fmtBool(_v:Bool, _verb:go.GoInt32):Void @:_0 __self__.value._fmtBool(_v, _verb);
    @:keep
    public dynamic function _badVerb(_verb:go.GoInt32):Void @:_0 __self__.value._badVerb(_verb);
    @:keep
    public dynamic function _unknownType(_v:go._internal.reflect.Reflect_value.Value):Void @:_0 __self__.value._unknownType(_v);
    @:keep
    public dynamic function writeString(_s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.writeString(_s);
    @:keep
    public dynamic function write(_b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_b);
    @:keep
    public dynamic function flag(_b:go.GoInt):Bool return @:_0 __self__.value.flag(_b);
    @:keep
    public dynamic function precision():{ var _0 : go.GoInt; var _1 : Bool; } return @:_0 __self__.value.precision();
    @:keep
    public dynamic function width():{ var _0 : go.GoInt; var _1 : Bool; } return @:_0 __self__.value.width();
    @:keep
    public dynamic function _free():Void @:_0 __self__.value._free();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.fmt.Fmt_t_pppointer.T_ppPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
