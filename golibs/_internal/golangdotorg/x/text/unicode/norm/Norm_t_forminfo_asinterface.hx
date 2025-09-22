package _internal.golangdotorg.x.text.unicode.norm;
import _internal.golangdotorg.x.text.transform.Transform;
import go._internal.unicode.utf8.Utf8;
import go._internal.encoding.binary.Binary;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
class T_formInfo_asInterface {
    @:keep
    public dynamic function _quickSpan(_src:_internal.golangdotorg.x.text.unicode.norm.Norm_t_input.T_input, _i:go.GoInt, _end:go.GoInt, _atEOF:Bool):{ var _0 : go.GoInt; var _1 : Bool; } return @:_0 __self__.value._quickSpan(_src, _i, _end, _atEOF);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : _internal.golangdotorg.x.text.unicode.norm.Norm_t_forminfopointer.T_formInfoPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
