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
class T_fmt_asInterface {
    @:keep
    public dynamic function _fmtFloat(_v:go.GoFloat64, _size:go.GoInt, _verb:go.GoInt32, _prec:go.GoInt):Void @:_0 __self__.value._fmtFloat(_v, _size, _verb, _prec);
    @:keep
    public dynamic function _fmtQc(_c:go.GoUInt64):Void @:_0 __self__.value._fmtQc(_c);
    @:keep
    public dynamic function _fmtC(_c:go.GoUInt64):Void @:_0 __self__.value._fmtC(_c);
    @:keep
    public dynamic function _fmtQ(_s:go.GoString):Void @:_0 __self__.value._fmtQ(_s);
    @:keep
    public dynamic function _fmtBx(_b:go.Slice<go.GoUInt8>, _digits:go.GoString):Void @:_0 __self__.value._fmtBx(_b, _digits);
    @:keep
    public dynamic function _fmtSx(_s:go.GoString, _digits:go.GoString):Void @:_0 __self__.value._fmtSx(_s, _digits);
    @:keep
    public dynamic function _fmtSbx(_s:go.GoString, _b:go.Slice<go.GoUInt8>, _digits:go.GoString):Void @:_0 __self__.value._fmtSbx(_s, _b, _digits);
    @:keep
    public dynamic function _fmtBs(_b:go.Slice<go.GoUInt8>):Void @:_0 __self__.value._fmtBs(_b);
    @:keep
    public dynamic function _fmtS(_s:go.GoString):Void @:_0 __self__.value._fmtS(_s);
    @:keep
    public dynamic function _truncate(_b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return @:_0 __self__.value._truncate(_b);
    @:keep
    public dynamic function _truncateString(_s:go.GoString):go.GoString return @:_0 __self__.value._truncateString(_s);
    @:keep
    public dynamic function _fmtInteger(_u:go.GoUInt64, _base:go.GoInt, _isSigned:Bool, _verb:go.GoInt32, _digits:go.GoString):Void @:_0 __self__.value._fmtInteger(_u, _base, _isSigned, _verb, _digits);
    @:keep
    public dynamic function _fmtUnicode(_u:go.GoUInt64):Void @:_0 __self__.value._fmtUnicode(_u);
    @:keep
    public dynamic function _fmtBoolean(_v:Bool):Void @:_0 __self__.value._fmtBoolean(_v);
    @:keep
    public dynamic function _padString(_s:go.GoString):Void @:_0 __self__.value._padString(_s);
    @:keep
    public dynamic function _pad(_b:go.Slice<go.GoUInt8>):Void @:_0 __self__.value._pad(_b);
    @:keep
    public dynamic function _writePadding(_n:go.GoInt):Void @:_0 __self__.value._writePadding(_n);
    @:keep
    public dynamic function _init(_buf:go.Ref<go._internal.fmt.Fmt_t_buffer.T_buffer>):Void @:_0 __self__.value._init(_buf);
    @:keep
    public dynamic function _clearflags():Void @:_0 __self__.value._clearflags();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.fmt.Fmt_t_fmtpointer.T_fmtPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
