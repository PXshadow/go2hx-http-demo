package _internal.golangdotorg.x.net.http.httpproxy;
import go._internal.os.Os;
import go._internal.net.url.Url;
import go._internal.fmt.Fmt;
import go._internal.net.Net;
import go._internal.strings.Strings;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.errors.Errors;
@:keep @:allow(_internal.golangdotorg.x.net.http.httpproxy.Httpproxy.Config_asInterface) class Config_static_extension {
    @:keep
    @:tdfield
    static public function proxyFunc( _cfg:go.Ref<_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_config.Config>):go.Ref<go._internal.net.url.Url_url.URL> -> { var _0 : go.Ref<go._internal.net.url.Url_url.URL>; var _1 : go.Error; } {
        @:recv var _cfg:go.Ref<_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_config.Config> = _cfg;
        var _cfg1 = (go.Go.setRef(({ config : (_cfg : _internal.golangdotorg.x.net.http.httpproxy.Httpproxy_config.Config)?.__copy__() } : _internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_config.T_config), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttpdothttpproxydothttpproxy_t_configdott_config.__type___internaldotgolangdotorgdotxdotnetdothttpdothttpproxydotHttpproxy_t_configdotT_config })) : go.Ref<_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_config.T_config>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L122"
        _cfg1._init();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L123"
        return _cfg1._proxyForURL;
    }
}
