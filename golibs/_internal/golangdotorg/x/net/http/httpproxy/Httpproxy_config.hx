package _internal.golangdotorg.x.net.http.httpproxy;
import go._internal.os.Os;
import go._internal.net.url.Url;
import go._internal.fmt.Fmt;
import go._internal.net.Net;
import go._internal.strings.Strings;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.errors.Errors;
@:structInit @:using(_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_config_static_extension.Config_static_extension) @:using(_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_config_static_extension.Config_static_extension) class Config {
    public var hTTPProxy : go.GoString = "";
    public var hTTPSProxy : go.GoString = "";
    public var noProxy : go.GoString = "";
    public var cGI : Bool = false;
    public function new(?hTTPProxy:go.GoString, ?hTTPSProxy:go.GoString, ?noProxy:go.GoString, ?cGI:Bool) {
        if (hTTPProxy != null) this.hTTPProxy = hTTPProxy;
        if (hTTPSProxy != null) this.hTTPSProxy = hTTPSProxy;
        if (noProxy != null) this.noProxy = noProxy;
        if (cGI != null) this.cGI = cGI;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "hTTPProxy", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "hTTPSProxy", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "noProxy", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "cGI", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new Config(hTTPProxy, hTTPSProxy, noProxy, cGI);
    }
}
