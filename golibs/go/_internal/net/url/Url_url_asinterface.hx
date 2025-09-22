package go._internal.net.url;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.fmt.Fmt;
import go._internal.path.Path;
import go._internal.strconv.Strconv;
import go._internal.sort.Sort;
class URL_asInterface {
    @:keep
    public dynamic function joinPath(_elem:haxe.Rest<go.GoString>):go.Ref<go._internal.net.url.Url_url.URL> return @:_0 __self__.value.joinPath(..._elem);
    @:keep
    public dynamic function unmarshalBinary(_text:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.unmarshalBinary(_text);
    @:keep
    public dynamic function marshalBinary():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.marshalBinary();
    @:keep
    public dynamic function port():go.GoString return @:_0 __self__.value.port();
    @:keep
    public dynamic function hostname():go.GoString return @:_0 __self__.value.hostname();
    @:keep
    public dynamic function requestURI():go.GoString return @:_0 __self__.value.requestURI();
    @:keep
    public dynamic function query():go._internal.net.url.Url_values.Values return @:_0 __self__.value.query();
    @:keep
    public dynamic function resolveReference(_ref:go.Ref<go._internal.net.url.Url_url.URL>):go.Ref<go._internal.net.url.Url_url.URL> return @:_0 __self__.value.resolveReference(_ref);
    @:keep
    public dynamic function parse(_ref:go.GoString):{ var _0 : go.Ref<go._internal.net.url.Url_url.URL>; var _1 : go.Error; } return @:_0 __self__.value.parse(_ref);
    @:keep
    public dynamic function isAbs():Bool return @:_0 __self__.value.isAbs();
    @:keep
    public dynamic function redacted():go.GoString return @:_0 __self__.value.redacted();
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:keep
    public dynamic function escapedFragment():go.GoString return @:_0 __self__.value.escapedFragment();
    @:keep
    public dynamic function _setFragment(_f:go.GoString):go.Error return @:_0 __self__.value._setFragment(_f);
    @:keep
    public dynamic function escapedPath():go.GoString return @:_0 __self__.value.escapedPath();
    @:keep
    public dynamic function _setPath(_p:go.GoString):go.Error return @:_0 __self__.value._setPath(_p);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.url.Url_urlpointer.URLPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
