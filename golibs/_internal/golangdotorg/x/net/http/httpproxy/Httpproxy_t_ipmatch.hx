package _internal.golangdotorg.x.net.http.httpproxy;
import go._internal.os.Os;
import go._internal.net.url.Url;
import go._internal.fmt.Fmt;
import go._internal.net.Net;
import go._internal.strings.Strings;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.errors.Errors;
@:structInit @:using(_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_ipmatch_static_extension.T_ipMatch_static_extension) @:using(_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_ipmatch_static_extension.T_ipMatch_static_extension) class T_ipMatch {
    public var _ip : go._internal.net.Net_ip.IP = (new go._internal.net.Net_ip.IP(0, 0) : go._internal.net.Net_ip.IP);
    public var _port : go.GoString = "";
    public function new(?_ip:go._internal.net.Net_ip.IP, ?_port:go.GoString) {
        if (_ip != null) this._ip = _ip;
        if (_port != null) this._port = _port;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_ip", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdotnet_ipdotip.__type__godot_internaldotnetdotNet_ipdotIP }, optional : false }, { name : "_port", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }])));
    public function __copy__() {
        return new T_ipMatch(_ip, _port);
    }
}
