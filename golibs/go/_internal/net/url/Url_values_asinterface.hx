package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
class Values_asInterface {
    @:keep
    public dynamic function encode():go.GoString return @:_0 __self__.value.encode();
    @:keep
    public dynamic function has(_key:go.GoString):Bool return @:_0 __self__.value.has(_key);
    @:keep
    public dynamic function del(_key:go.GoString):Void @:_0 __self__.value.del(_key);
    @:keep
    public dynamic function add(_key:go.GoString, _value:go.GoString):Void @:_0 __self__.value.add(_key, _value);
    @:keep
    public dynamic function set(_key:go.GoString, _value:go.GoString):Void @:_0 __self__.value.set(_key, _value);
    @:keep
    public dynamic function get(_key:go.GoString):go.GoString return @:_0 __self__.value.get(_key);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.url.Url_valuespointer.ValuesPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
