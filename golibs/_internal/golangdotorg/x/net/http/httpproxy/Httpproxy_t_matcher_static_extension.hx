package _internal.golangdotorg.x.net.http.httpproxy;
import go._internal.os.Os;
import go._internal.net.url.Url;
import go._internal.fmt.Fmt;
import go._internal.net.Net;
import go._internal.strings.Strings;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.errors.Errors;
@:keep class T_matcher_static_extension {
    @:interfacetypeffun
    static public function _match(t:_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_matcher.T_matcher, _host:go.GoString, _port:go.GoString, _ip:go._internal.net.Net_ip.IP):Bool return t._match(_host, _port, _ip);
}
