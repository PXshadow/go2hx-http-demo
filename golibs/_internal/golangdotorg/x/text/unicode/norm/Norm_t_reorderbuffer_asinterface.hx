package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
class T_reorderBuffer_asInterface {
    @:keep
    public dynamic function _compose():Void @:_0 __self__.value._compose();
    @:keep
    public dynamic function _combineHangul(_s:go.GoInt, _i:go.GoInt, _k:go.GoInt):Void @:_0 __self__.value._combineHangul(_s, _i, _k);
    @:keep
    public dynamic function _decomposeHangul(_r:go.GoInt32):Void @:_0 __self__.value._decomposeHangul(_r);
    @:keep
    public dynamic function _bytesAt(_n:go.GoInt):go.Slice<go.GoUInt8> return @:_0 __self__.value._bytesAt(_n);
    @:keep
    public dynamic function _runeAt(_n:go.GoInt):go.GoInt32 return @:_0 __self__.value._runeAt(_n);
    @:keep
    public dynamic function _assignRune(_pos:go.GoInt, _r:go.GoInt32):Void @:_0 __self__.value._assignRune(_pos, _r);
    @:keep
    public dynamic function _appendRune(_r:go.GoInt32):Void @:_0 __self__.value._appendRune(_r);
    @:keep
    public dynamic function _insertCGJ():Void @:_0 __self__.value._insertCGJ();
    @:keep
    public dynamic function _insertSingle(_src:_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input, _i:go.GoInt, _info:_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties):Void @:_0 __self__.value._insertSingle(_src, _i, _info);
    @:keep
    public dynamic function _insertDecomposed(_dcomp:go.Slice<go.GoUInt8>):_internal.golangdotorg.x.text.unicode.norm.Norm_t_inserterr.T_insertErr return @:_0 __self__.value._insertDecomposed(_dcomp);
    @:keep
    public dynamic function _insertUnsafe(_src:_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input, _i:go.GoInt, _info:_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties):Void @:_0 __self__.value._insertUnsafe(_src, _i, _info);
    @:keep
    public dynamic function _insertFlush(_src:_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input, _i:go.GoInt, _info:_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties):_internal.golangdotorg.x.text.unicode.norm.Norm_t_inserterr.T_insertErr return @:_0 __self__.value._insertFlush(_src, _i, _info);
    @:keep
    public dynamic function _insertOrdered(_info:_internal.golangdotorg.x.text.unicode.norm.Norm_properties.Properties):Void @:_0 __self__.value._insertOrdered(_info);
    @:keep
    public dynamic function _flushCopy(_buf:go.Slice<go.GoUInt8>):go.GoInt return @:_0 __self__.value._flushCopy(_buf);
    @:keep
    public dynamic function _flush(_out:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return @:_0 __self__.value._flush(_out);
    @:keep
    public dynamic function _doFlush():Bool return @:_0 __self__.value._doFlush();
    @:keep
    public dynamic function _reset():Void @:_0 __self__.value._reset();
    @:keep
    public dynamic function _setFlusher(_out:go.Slice<go.GoUInt8>, _f:go.Ref<_internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbuffer.T_reorderBuffer> -> Bool):Void @:_0 __self__.value._setFlusher(_out, _f);
    @:keep
    public dynamic function _initString(_f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _src:go.GoString):Void @:_0 __self__.value._initString(_f, _src);
    @:keep
    public dynamic function _init(_f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _src:go.Slice<go.GoUInt8>):Void @:_0 __self__.value._init(_f, _src);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : _internal.golangdotorg.x.text.unicode.norm.Norm_t_reorderbufferpointer.T_reorderBufferPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
