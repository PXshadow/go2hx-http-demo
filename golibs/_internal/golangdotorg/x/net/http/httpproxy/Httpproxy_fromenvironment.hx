package _internal.golangdotorg.x.net.http.httpproxy;
import go._internal.os.Os;
import go._internal.net.url.Url;
import go._internal.fmt.Fmt;
import go._internal.net.Net;
import go._internal.strings.Strings;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.errors.Errors;
function fromEnvironment():go.Ref<_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_config.Config> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L90"
        return (go.Go.setRef(({ hTTPProxy : _internal.golangdotorg.x.net.http.httpproxy.Httpproxy__getenvany._getEnvAny(("HTTP_PROXY" : go.GoString), ("http_proxy" : go.GoString))?.__copy__(), hTTPSProxy : _internal.golangdotorg.x.net.http.httpproxy.Httpproxy__getenvany._getEnvAny(("HTTPS_PROXY" : go.GoString), ("https_proxy" : go.GoString))?.__copy__(), noProxy : _internal.golangdotorg.x.net.http.httpproxy.Httpproxy__getenvany._getEnvAny(("NO_PROXY" : go.GoString), ("no_proxy" : go.GoString))?.__copy__(), cGI : go._internal.os.Os_getenv.getenv(("REQUEST_METHOD" : go.GoString)) != ((go.Go.str() : go.GoString)) } : _internal.golangdotorg.x.net.http.httpproxy.Httpproxy_config.Config), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttpdothttpproxydothttpproxy_configdotconfig.__type___internaldotgolangdotorgdotxdotnetdothttpdothttpproxydotHttpproxy_configdotConfig })) : go.Ref<_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_config.Config>);
    }
