package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
class T_input_asInterface {
    @:keep
    public dynamic function _hangul(_p:go.GoInt):go.GoInt32 return @:_0 __self__.value._hangul(_p);
    @:keep
    public dynamic function _charinfoNFKC(_p:go.GoInt):{ var _0 : go.GoUInt16; var _1 : go.GoInt; } return @:_0 __self__.value._charinfoNFKC(_p);
    @:keep
    public dynamic function _charinfoNFC(_p:go.GoInt):{ var _0 : go.GoUInt16; var _1 : go.GoInt; } return @:_0 __self__.value._charinfoNFC(_p);
    @:keep
    public dynamic function _copySlice(_buf:go.Slice<go.GoUInt8>, _b:go.GoInt, _e:go.GoInt):go.GoInt return @:_0 __self__.value._copySlice(_buf, _b, _e);
    @:keep
    public dynamic function _appendSlice(_buf:go.Slice<go.GoUInt8>, _b:go.GoInt, _e:go.GoInt):go.Slice<go.GoUInt8> return @:_0 __self__.value._appendSlice(_buf, _b, _e);
    @:keep
    public dynamic function _skipContinuationBytes(_p:go.GoInt):go.GoInt return @:_0 __self__.value._skipContinuationBytes(_p);
    @:keep
    public dynamic function _skipASCII(_p:go.GoInt, _max:go.GoInt):go.GoInt return @:_0 __self__.value._skipASCII(_p, _max);
    @:keep
    public dynamic function __byte(_p:go.GoInt):go.GoUInt8 return @:_0 __self__.value.__byte(_p);
    @:keep
    public dynamic function _setString(_str:go.GoString):Void @:_0 __self__.value._setString(_str);
    @:keep
    public dynamic function _setBytes(_str:go.Slice<go.GoUInt8>):Void @:_0 __self__.value._setBytes(_str);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : _internal.golangdotorg.x.text.unicode.norm.Norm_t_inputpointer.T_inputPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
