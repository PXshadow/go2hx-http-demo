package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
class Error_asInterface {
    @:keep
    public dynamic function temporary():Bool return @:_0 __self__.value.temporary();
    @:keep
    public dynamic function timeout():Bool return @:_0 __self__.value.timeout();
    @:keep
    public dynamic function error():go.GoString return @:_0 __self__.value.error();
    @:keep
    public dynamic function unwrap():go.Error return @:_0 __self__.value.unwrap();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.url.Url_errorpointer.ErrorPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
