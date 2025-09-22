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
class T_ss_asInterface {
    @:keep
    public dynamic function _doScanf(_format:go.GoString, _a:go.Slice<go.AnyInterface>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._doScanf(_format, _a);
    @:keep
    public dynamic function _advance(_format:go.GoString):go.GoInt return @:_0 __self__.value._advance(_format);
    @:keep
    public dynamic function _doScan(_a:go.Slice<go.AnyInterface>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._doScan(_a);
    @:keep
    public dynamic function _scanOne(_verb:go.GoInt32, _arg:go.AnyInterface):Void @:_0 __self__.value._scanOne(_verb, _arg);
    @:keep
    public dynamic function _scanPercent():Void @:_0 __self__.value._scanPercent();
    @:keep
    public dynamic function _hexString():go.GoString return @:_0 __self__.value._hexString();
    @:keep
    public dynamic function _hexByte():{ var _0 : go.GoUInt8; var _1 : Bool; } return @:_0 __self__.value._hexByte();
    @:keep
    public dynamic function _quotedString():go.GoString return @:_0 __self__.value._quotedString();
    @:keep
    public dynamic function _convertString(_verb:go.GoInt32):go.GoString return @:_0 __self__.value._convertString(_verb);
    @:keep
    public dynamic function _scanComplex(_verb:go.GoInt32, _n:go.GoInt):go.GoComplex128 return @:_0 __self__.value._scanComplex(_verb, _n);
    @:keep
    public dynamic function _convertFloat(_str:go.GoString, _n:go.GoInt):go.GoFloat64 return @:_0 __self__.value._convertFloat(_str, _n);
    @:keep
    public dynamic function _complexTokens():{ var _0 : go.GoString; var _1 : go.GoString; } return @:_0 __self__.value._complexTokens();
    @:keep
    public dynamic function _floatToken():go.GoString return @:_0 __self__.value._floatToken();
    @:keep
    public dynamic function _scanUint(_verb:go.GoInt32, _bitSize:go.GoInt):go.GoUInt64 return @:_0 __self__.value._scanUint(_verb, _bitSize);
    @:keep
    public dynamic function _scanInt(_verb:go.GoInt32, _bitSize:go.GoInt):go.GoInt64 return @:_0 __self__.value._scanInt(_verb, _bitSize);
    @:keep
    public dynamic function _scanBasePrefix():{ var _0 : go.GoInt; var _1 : go.GoString; var _2 : Bool; } return @:_0 __self__.value._scanBasePrefix();
    @:keep
    public dynamic function _scanRune(_bitSize:go.GoInt):go.GoInt64 return @:_0 __self__.value._scanRune(_bitSize);
    @:keep
    public dynamic function _scanNumber(_digits:go.GoString, _haveDigits:Bool):go.GoString return @:_0 __self__.value._scanNumber(_digits, _haveDigits);
    @:keep
    public dynamic function _getBase(_verb:go.GoInt32):{ var _0 : go.GoInt; var _1 : go.GoString; } return @:_0 __self__.value._getBase(_verb);
    @:keep
    public dynamic function _scanBool(_verb:go.GoInt32):Bool return @:_0 __self__.value._scanBool(_verb);
    @:keep
    public dynamic function _okVerb(_verb:go.GoInt32, _okVerbs:go.GoString, _typ:go.GoString):Bool return @:_0 __self__.value._okVerb(_verb, _okVerbs, _typ);
    @:keep
    public dynamic function _accept(_ok:go.GoString):Bool return @:_0 __self__.value._accept(_ok);
    @:keep
    public dynamic function _notEOF():Void @:_0 __self__.value._notEOF();
    @:keep
    public dynamic function _peek(_ok:go.GoString):Bool return @:_0 __self__.value._peek(_ok);
    @:keep
    public dynamic function _consume(_ok:go.GoString, _accept:Bool):Bool return @:_0 __self__.value._consume(_ok, _accept);
    @:keep
    public dynamic function _token(_skipSpace:Bool, _f:go.GoInt32 -> Bool):go.Slice<go.GoUInt8> return @:_0 __self__.value._token(_skipSpace, _f);
    @:keep
    public dynamic function skipSpace():Void @:_0 __self__.value.skipSpace();
    @:keep
    public dynamic function _free(_old:go._internal.fmt.Fmt_t_ssave.T_ssave):Void @:_0 __self__.value._free(_old);
    @:keep
    public dynamic function token(_skipSpace:Bool, _f:go.GoInt32 -> Bool):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.token(_skipSpace, _f);
    @:keep
    public dynamic function _errorString(_err:go.GoString):Void @:_0 __self__.value._errorString(_err);
    @:keep
    public dynamic function _error(_err:go.Error):Void @:_0 __self__.value._error(_err);
    @:keep
    public dynamic function unreadRune():go.Error return @:_0 __self__.value.unreadRune();
    @:keep
    public dynamic function _mustReadRune():go.GoInt32 return @:_0 __self__.value._mustReadRune();
    @:keep
    public dynamic function _getRune():go.GoInt32 return @:_0 __self__.value._getRune();
    @:keep
    public dynamic function width():{ var _0 : go.GoInt; var _1 : Bool; } return @:_0 __self__.value.width();
    @:keep
    public dynamic function readRune():{ var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value.readRune();
    @:keep
    public dynamic function read(_buf:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_buf);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.fmt.Fmt_t_sspointer.T_ssPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
