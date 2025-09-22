package _internal.golangdotorg.x.text.unicode.bidi;
import go._internal.bytes.Bytes;
import go._internal.container.list.List;
import go._internal.fmt.Fmt;
import go._internal.unicode.utf8.Utf8;
import go._internal.sort.Sort;
import go._internal.log.Log;
class Ordering_asInterface {
    @:keep
    public dynamic function run(_i:go.GoInt):_internal.golangdotorg.x.text.unicode.bidi.Bidi_run.Run return @:_0 __self__.value.run(_i);
    @:keep
    public dynamic function numRuns():go.GoInt return @:_0 __self__.value.numRuns();
    @:keep
    public dynamic function direction():_internal.golangdotorg.x.text.unicode.bidi.Bidi_direction.Direction return @:_0 __self__.value.direction();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : _internal.golangdotorg.x.text.unicode.bidi.Bidi_orderingpointer.OrderingPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
