package _internal.golangdotorg.x.net.http.httpproxy;
import go._internal.os.Os;
import go._internal.net.url.Url;
import go._internal.fmt.Fmt;
import go._internal.net.Net;
import go._internal.strings.Strings;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.errors.Errors;
@:structInit @:using(_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_cidrmatch_static_extension.T_cidrMatch_static_extension) @:using(_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_cidrmatch_static_extension.T_cidrMatch_static_extension) class T_cidrMatch {
    public var _cidr : go.Ref<go._internal.net.Net_ipnet.IPNet> = (null : go.Ref<go._internal.net.Net_ipnet.IPNet>);
    public function new(?_cidr:go.Ref<go._internal.net.Net_ipnet.IPNet>) {
        if (_cidr != null) this._cidr = _cidr;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_cidr", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipnetdotipnet.__type__godot_internaldotnetdotNet_ipnetdotIPNet }) }, optional : false }])));
    public function __copy__() {
        return new T_cidrMatch(_cidr);
    }
}
