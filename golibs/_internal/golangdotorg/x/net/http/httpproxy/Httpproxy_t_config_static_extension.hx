package _internal.golangdotorg.x.net.http.httpproxy;
import go._internal.os.Os;
import go._internal.net.url.Url;
import go._internal.fmt.Fmt;
import go._internal.net.Net;
import go._internal.strings.Strings;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.errors.Errors;
@:keep @:allow(_internal.golangdotorg.x.net.http.httpproxy.Httpproxy.T_config_asInterface) class T_config_static_extension {
    @:keep
    @:tdfield
    static public function _init( _c:go.Ref<_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_config.T_config>):Void {
        @:recv var _c:go.Ref<_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_config.T_config> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L208"
        {
            var __tmp__ = _internal.golangdotorg.x.net.http.httpproxy.Httpproxy__parseproxy._parseProxy((@:checkr _c ?? throw "null pointer dereference").config.hTTPProxy?.__copy__()), _parsed:go.Ref<go._internal.net.url.Url_url.URL> = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err == null) {
                (@:checkr _c ?? throw "null pointer dereference")._httpProxy = _parsed;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L211"
        {
            var __tmp__ = _internal.golangdotorg.x.net.http.httpproxy.Httpproxy__parseproxy._parseProxy((@:checkr _c ?? throw "null pointer dereference").config.hTTPSProxy?.__copy__()), _parsed:go.Ref<go._internal.net.url.Url_url.URL> = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err == null) {
                (@:checkr _c ?? throw "null pointer dereference")._httpsProxy = _parsed;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L215"
        if (go._internal.strings.Strings_split.split((@:checkr _c ?? throw "null pointer dereference").config.noProxy?.__copy__(), ("," : go.GoString)) != null) for (__0 => _p in go._internal.strings.Strings_split.split((@:checkr _c ?? throw "null pointer dereference").config.noProxy?.__copy__(), ("," : go.GoString))) {
            _p = go._internal.strings.Strings_tolower.toLower(go._internal.strings.Strings_trimspace.trimSpace(_p?.__copy__())?.__copy__())?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L217"
            if ((_p.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L218"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L221"
            if (_p == (("*" : go.GoString))) {
                (@:checkr _c ?? throw "null pointer dereference")._ipMatchers = (new go.Slice<_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_matcher.T_matcher>(1, 1, ...[go.Go.asInterface((new _internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_allmatch.T_allMatch() : _internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_allmatch.T_allMatch), _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttpdothttpproxydothttpproxy_t_allmatchdott_allmatch.__type___internaldotgolangdotorgdotxdotnetdothttpdothttpproxydotHttpproxy_t_allmatchdotT_allMatch)]) : go.Slice<_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_matcher.T_matcher>);
                (@:checkr _c ?? throw "null pointer dereference")._domainMatchers = (new go.Slice<_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_matcher.T_matcher>(1, 1, ...[go.Go.asInterface((new _internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_allmatch.T_allMatch() : _internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_allmatch.T_allMatch), _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttpdothttpproxydothttpproxy_t_allmatchdott_allmatch.__type___internaldotgolangdotorgdotxdotnetdothttpdothttpproxydotHttpproxy_t_allmatchdotT_allMatch)]) : go.Slice<_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_matcher.T_matcher>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L224"
                return;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L228"
            {
                var __tmp__ = go._internal.net.Net_parsecidr.parseCIDR(_p?.__copy__()), __1:go._internal.net.Net_ip.IP = __tmp__._0, _pnet:go.Ref<go._internal.net.Net_ipnet.IPNet> = __tmp__._1, _err:go.Error = __tmp__._2;
                if (_err == null) {
                    (@:checkr _c ?? throw "null pointer dereference")._ipMatchers = ((@:checkr _c ?? throw "null pointer dereference")._ipMatchers.__append__(go.Go.asInterface(({ _cidr : _pnet } : _internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_cidrmatch.T_cidrMatch), _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttpdothttpproxydothttpproxy_t_cidrmatchdott_cidrmatch.__type___internaldotgolangdotorgdotxdotnetdothttpdothttpproxydotHttpproxy_t_cidrmatchdotT_cidrMatch)) : go.Slice<_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_matcher.T_matcher>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L230"
                    continue;
                };
            };
            var __tmp__ = go._internal.net.Net_splithostport.splitHostPort(_p?.__copy__()), _phost:go.GoString = __tmp__._0, _pport:go.GoString = __tmp__._1, _err:go.Error = __tmp__._2;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L235"
            if (_err == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L236"
                if ((_phost.length) == ((0 : go.GoInt))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L238"
                    continue;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L240"
                if (((_phost[(0 : go.GoInt)] == (91 : go.GoUInt8)) && (_phost[((_phost.length) - (1 : go.GoInt) : go.GoInt)] == (93 : go.GoUInt8)) : Bool)) {
                    _phost = (_phost.__slice__((1 : go.GoInt), ((_phost.length) - (1 : go.GoInt) : go.GoInt)) : go.GoString)?.__copy__();
                };
            } else {
                _phost = _p?.__copy__();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L247"
            {
                var _pip = (go._internal.net.Net_parseip.parseIP(_phost?.__copy__()) : go._internal.net.Net_ip.IP);
                if (_pip != null) {
                    (@:checkr _c ?? throw "null pointer dereference")._ipMatchers = ((@:checkr _c ?? throw "null pointer dereference")._ipMatchers.__append__(go.Go.asInterface(({ _ip : _pip, _port : _pport?.__copy__() } : _internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_ipmatch.T_ipMatch), _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttpdothttpproxydothttpproxy_t_ipmatchdott_ipmatch.__type___internaldotgolangdotorgdotxdotnetdothttpdothttpproxydotHttpproxy_t_ipmatchdotT_ipMatch)) : go.Slice<_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_matcher.T_matcher>);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L249"
                    continue;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L252"
            if ((_phost.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L254"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L261"
            if (go._internal.strings.Strings_hasprefix.hasPrefix(_phost?.__copy__(), ("*." : go.GoString))) {
                _phost = (_phost.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
            };
            var _matchHost = (false : Bool);
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L265"
            if (_phost[(0 : go.GoInt)] != ((46 : go.GoUInt8))) {
                _matchHost = true;
                _phost = (("." : go.GoString) + _phost?.__copy__() : go.GoString)?.__copy__();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L269"
            {
                var __tmp__ = _internal.golangdotorg.x.net.http.httpproxy.Httpproxy__idnaascii._idnaASCII(_phost?.__copy__()), _v:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err == null) {
                    _phost = _v?.__copy__();
                };
            };
            (@:checkr _c ?? throw "null pointer dereference")._domainMatchers = ((@:checkr _c ?? throw "null pointer dereference")._domainMatchers.__append__(go.Go.asInterface(({ _host : _phost?.__copy__(), _port : _pport?.__copy__(), _matchHost : _matchHost } : _internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_domainmatch.T_domainMatch), _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttpdothttpproxydothttpproxy_t_domainmatchdott_domainmatch.__type___internaldotgolangdotorgdotxdotnetdothttpdothttpproxydotHttpproxy_t_domainmatchdotT_domainMatch)) : go.Slice<_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_matcher.T_matcher>);
        };
    }
    @:keep
    @:tdfield
    static public function _useProxy( _cfg:go.Ref<_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_config.T_config>, _addr:go.GoString):Bool {
        @:recv var _cfg:go.Ref<_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_config.T_config> = _cfg;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L173"
        if ((_addr.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L174"
            return true;
        };
        var __tmp__ = go._internal.net.Net_splithostport.splitHostPort(_addr?.__copy__()), _host:go.GoString = __tmp__._0, _port:go.GoString = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L177"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L178"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L180"
        if (_host == (("localhost" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L181"
            return false;
        };
        var _ip = (go._internal.net.Net_parseip.parseIP(_host?.__copy__()) : go._internal.net.Net_ip.IP);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L184"
        if (_ip != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L185"
            if (_ip.isLoopback()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L186"
                return false;
            };
        };
        _addr = go._internal.strings.Strings_tolower.toLower(go._internal.strings.Strings_trimspace.trimSpace(_host?.__copy__())?.__copy__())?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L192"
        if (_ip != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L193"
            if ((@:checkr _cfg ?? throw "null pointer dereference")._ipMatchers != null) for (__0 => _m in (@:checkr _cfg ?? throw "null pointer dereference")._ipMatchers) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L194"
                if (_m._match(_addr?.__copy__(), _port?.__copy__(), _ip)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L195"
                    return false;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L199"
        if ((@:checkr _cfg ?? throw "null pointer dereference")._domainMatchers != null) for (__0 => _m in (@:checkr _cfg ?? throw "null pointer dereference")._domainMatchers) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L200"
            if (_m._match(_addr?.__copy__(), _port?.__copy__(), _ip)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L201"
                return false;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L204"
        return true;
    }
    @:keep
    @:tdfield
    static public function _proxyForURL( _cfg:go.Ref<_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_config.T_config>, _reqURL:go.Ref<go._internal.net.url.Url_url.URL>):{ var _0 : go.Ref<go._internal.net.url.Url_url.URL>; var _1 : go.Error; } {
        @:recv var _cfg:go.Ref<_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_config.T_config> = _cfg;
        var _proxy:go.Ref<go._internal.net.url.Url_url.URL> = (null : go.Ref<go._internal.net.url.Url_url.URL>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L128"
        if ((@:checkr _reqURL ?? throw "null pointer dereference").scheme == (("https" : go.GoString))) {
            _proxy = (@:checkr _cfg ?? throw "null pointer dereference")._httpsProxy;
        } else if ((@:checkr _reqURL ?? throw "null pointer dereference").scheme == (("http" : go.GoString))) {
            _proxy = (@:checkr _cfg ?? throw "null pointer dereference")._httpProxy;
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L132"
            if ((({
                final value = _proxy;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && (@:checkr _cfg ?? throw "null pointer dereference").config.cGI : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L133"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("refusing to use HTTP_PROXY value in CGI environment; see golang.org/s/cgihttpproxy" : go.GoString)) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L136"
        if (({
            final value = _proxy;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L137"
            return { _0 : null, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L139"
        if (!_cfg._useProxy(_internal.golangdotorg.x.net.http.httpproxy.Httpproxy__canonicaladdr._canonicalAddr(_reqURL)?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L140"
            return { _0 : null, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/vendor/golang.org/x/net/http/httpproxy/proxy.go#L143"
        return { _0 : _proxy, _1 : (null : go.Error) };
    }
    @:embedded
    @:embeddededffieldsffun
    public static function proxyFunc( __self__:_internal.golangdotorg.x.net.http.httpproxy.Httpproxy_t_config.T_config):go.Ref<go._internal.net.url.Url_url.URL> -> { var _0 : go.Ref<go._internal.net.url.Url_url.URL>; var _1 : go.Error; } return @:_5 __self__.proxyFunc();
}
