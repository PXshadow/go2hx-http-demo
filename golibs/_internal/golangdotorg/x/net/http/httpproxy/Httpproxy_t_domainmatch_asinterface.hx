package _internal.golangdotorg.x.net.http.httpproxy;
import go._internal.os.Os;
import go._internal.net.url.Url;
import go._internal.fmt.Fmt;
import go._internal.net.Net;
import go._internal.strings.Strings;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.errors.Errors;
class T_domainMatch_asInterface {
    @:keep
    public dynamic function _match(_host:go.GoString, _port:go.GoString, _ip:go._internal.net.Net_ip.IP):Bool return @:_0 __self__.value._match(_host, _port, _ip);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : _internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_domainmatchpointer.T_domainMatchPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
