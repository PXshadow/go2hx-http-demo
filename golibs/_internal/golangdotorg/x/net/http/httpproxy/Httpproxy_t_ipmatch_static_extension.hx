package _internal.golangdotorg.x.net.http.httpproxy;
import go._internal.os.Os;
import go._internal.net.url.Url;
import go._internal.fmt.Fmt;
import go._internal.net.Net;
import go._internal.strings.Strings;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.errors.Errors;
@:keep @:allow(_internal.golangdotorg.x.net.http.httpproxy.Httpproxy.T_ipMatch_asInterface) class T_ipMatch_static_extension {
    @:keep
    @:tdfield
    static public function _match( _m:_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_ipmatch.T_ipMatch, _host:go.GoString, _port:go.GoString, _ip:go._internal.net.Net_ip.IP):Bool {
        @:recv var _m:_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_ipmatch.T_ipMatch = _m?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L352"
        if (_m._ip.equal(_ip)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L353"
            return ((_m._port == (go.Go.str() : go.GoString)) || (_m._port == _port) : Bool);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L355"
        return false;
    }
}
