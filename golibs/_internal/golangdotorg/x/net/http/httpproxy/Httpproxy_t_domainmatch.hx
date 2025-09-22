package _internal.golangdotorg.x.net.http.httpproxy;
import go._internal.os.Os;
import go._internal.net.url.Url;
import go._internal.fmt.Fmt;
import go._internal.net.Net;
import go._internal.strings.Strings;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.errors.Errors;
@:structInit @:using(_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_domainmatch_static_extension.T_domainMatch_static_extension) @:using(_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_domainmatch_static_extension.T_domainMatch_static_extension) class T_domainMatch {
    public var _host : go.GoString = "";
    public var _port : go.GoString = "";
    public var _matchHost : Bool = false;
    public function new(?_host:go.GoString, ?_port:go.GoString, ?_matchHost:Bool) {
        if (_host != null) this._host = _host;
        if (_port != null) this._port = _port;
        if (_matchHost != null) this._matchHost = _matchHost;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_host", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_port", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_matchHost", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new T_domainMatch(_host, _port, _matchHost);
    }
}
