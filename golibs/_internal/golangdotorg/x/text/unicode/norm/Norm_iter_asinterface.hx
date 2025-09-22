package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
class Iter_asInterface {
    @:keep
    public dynamic function next():go.Slice<go.GoUInt8> return @:_0 __self__.value.next();
    @:keep
    public dynamic function done():Bool return @:_0 __self__.value.done();
    @:keep
    public dynamic function _setDone():Void @:_0 __self__.value._setDone();
    @:keep
    public dynamic function pos():go.GoInt return @:_0 __self__.value.pos();
    @:keep
    public dynamic function _returnSlice(_a:go.GoInt, _b:go.GoInt):go.Slice<go.GoUInt8> return @:_0 __self__.value._returnSlice(_a, _b);
    @:keep
    public dynamic function seek(_offset:go.GoInt64, _whence:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value.seek(_offset, _whence);
    @:keep
    public dynamic function initString(_f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _src:go.GoString):Void @:_0 __self__.value.initString(_f, _src);
    @:keep
    public dynamic function init(_f:_internal.golangdotorg.x.text.unicode.norm.Norm_form.Form, _src:go.Slice<go.GoUInt8>):Void @:_0 __self__.value.init(_f, _src);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : _internal.golangdotorg.x.text.unicode.norm.Norm_iterpointer.IterPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
