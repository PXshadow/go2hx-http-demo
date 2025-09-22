package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
class Run_asInterface {
    @:keep
    public dynamic function pos():{ var _0 : go.GoInt; var _1 : go.GoInt; } return @:_0 __self__.value.pos();
    @:keep
    public dynamic function direction():_internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction return @:_0 __self__.value.direction();
    @:keep
    public dynamic function bytes():go.Slice<go.GoUInt8> return @:_0 __self__.value.bytes();
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : _internal.golangdotorg.x.text.unicode.bidi.Bidi_runpointer.RunPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
