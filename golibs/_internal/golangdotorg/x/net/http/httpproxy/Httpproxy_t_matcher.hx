package _internal.golangdotorg.x.net.http.httpproxy;
import go._internal.os.Os;
import go._internal.net.url.Url;
import go._internal.fmt.Fmt;
import go._internal.net.Net;
import go._internal.strings.Strings;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.errors.Errors;
@:interface typedef T_matcher = go.StructType & {
    /**
        * match returns true if the host and optional port or ip and optional port
        * are allowed
        
        
    **/
    @:interfacetypeffun
    public dynamic function _match(_host:go.GoString, _port:go.GoString, _ip:go._internal.net.Net_ip.IP):Bool;
};
