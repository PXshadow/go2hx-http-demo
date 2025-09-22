package _internal.golangdotorg.x.net.http.httpproxy;
import go._internal.os.Os;
import go._internal.net.url.Url;
import go._internal.fmt.Fmt;
import go._internal.net.Net;
import go._internal.strings.Strings;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.errors.Errors;
function _parseProxy(_proxy:go.GoString):{ var _0 : go.Ref<go._internal.net.url.Url_url.URL>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L147"
        if (_proxy == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L148"
            return { _0 : null, _1 : (null : go.Error) };
        };
        var __tmp__ = go._internal.net.url.Url_parse.parse(_proxy?.__copy__()), _proxyURL:go.Ref<go._internal.net.url.Url_url.URL> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L152"
        if (((_err != null) || ((((@:checkr _proxyURL ?? throw "null pointer dereference").scheme != (("http" : go.GoString)) && (@:checkr _proxyURL ?? throw "null pointer dereference").scheme != (("https" : go.GoString)) : Bool) && ((@:checkr _proxyURL ?? throw "null pointer dereference").scheme != ("socks5" : go.GoString)) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L159"
            {
                var __tmp__ = go._internal.net.url.Url_parse.parse((("http://" : go.GoString) + _proxy?.__copy__() : go.GoString)?.__copy__()), _proxyURL:go.Ref<go._internal.net.url.Url_url.URL> = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err == null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L160"
                    return { _0 : _proxyURL, _1 : (null : go.Error) };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L163"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L164"
            return { _0 : null, _1 : go._internal.fmt.Fmt_errorf.errorf(("invalid proxy address %q: %v" : go.GoString), new go.AnyInterface(_proxy, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), ({
                final __t__ = _err;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            })) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L166"
        return { _0 : _proxyURL, _1 : (null : go.Error) };
    }
