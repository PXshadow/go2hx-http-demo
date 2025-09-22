package go._internal.net.http;
import go._internal.errors.Errors;
import go._internal.strings.Strings;
import go._internal.time.Time;
import go._internal.os.Os;
import go._internal.bufio.Bufio;
import go._internal.syscall.js.Js;
import go._internal.internal.godebug.Godebug;
import go._internal.net.http.internal.Internal;
import go._internal.reflect.Reflect;
import go._internal.io.Io;
import go._internal.log.Log;
import go._internal.fmt.Fmt;
import go._internal.context.Context;
import go._internal.encoding.base64.Base64;
import go._internal.net.http.internal.ascii.Ascii;
import go._internal.net.textproto.Textproto;
import go._internal.strconv.Strconv;
import go._internal.net.Net;
import go._internal.io.fs.Fs;
import go._internal.sort.Sort;
import go._internal.mime.Mime;
import go._internal.path.filepath.Filepath;
import go._internal.mime.multipart.Multipart;
import go._internal.path.Path;
import go._internal.encoding.binary.Binary;
import go._internal.runtime.Runtime;
import go._internal.bytes.Bytes;
import _internal.golangdotorg.x.net.http.httpguts.Httpguts;
import _internal.golangdotorg.x.net.idna.Idna;
import go._internal.net.http.httptrace.Httptrace;
import go._internal.net.url.Url;
import _internal.golangdotorg.x.net.http.httpproxy.Httpproxy;
import _internal.golangdotorg.x.net.http2.hpack.Hpack;
import go._internal.sync.atomic_.Atomic_;
import go._internal.math.rand.Rand;
import go._internal.sync.Sync;
import go._internal.compress.gzip.Gzip;
import go._internal.crypto.tls.Tls;
import go._internal.container.list.List;
import go._internal.internal.safefilepath.Safefilepath;
@:keep @:allow(go._internal.net.http.Http.T_connectMethod_asInterface) class T_connectMethod_static_extension {
    @:keep
    @:tdfield
    static public function _tlsHost( _cm:go.Ref<go._internal.net.http.Http_t_connectmethod.T_connectMethod>):go.GoString {
        @:recv var _cm:go.Ref<go._internal.net.http.Http_t_connectmethod.T_connectMethod> = _cm;
        var _h = ((@:checkr _cm ?? throw "null pointer dereference")._targetAddr?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1872"
        if (go._internal.net.http.Http__hasport._hasPort(_h?.__copy__())) {
            _h = (_h.__slice__(0, go._internal.strings.Strings_lastindex.lastIndex(_h?.__copy__(), (":" : go.GoString))) : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1875"
        return _h?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _addr( _cm:go.Ref<go._internal.net.http.Http_t_connectmethod.T_connectMethod>):go.GoString {
        @:recv var _cm:go.Ref<go._internal.net.http.Http_t_connectmethod.T_connectMethod> = _cm;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1862"
        if (({
            final value = (@:checkr _cm ?? throw "null pointer dereference")._proxyURL;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1863"
            return go._internal.net.http.Http__canonicaladdr._canonicalAddr((@:checkr _cm ?? throw "null pointer dereference")._proxyURL)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1865"
        return (@:checkr _cm ?? throw "null pointer dereference")._targetAddr?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _scheme( _cm:go.Ref<go._internal.net.http.Http_t_connectmethod.T_connectMethod>):go.GoString {
        @:recv var _cm:go.Ref<go._internal.net.http.Http_t_connectmethod.T_connectMethod> = _cm;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1854"
        if (({
            final value = (@:checkr _cm ?? throw "null pointer dereference")._proxyURL;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1855"
            return (@:checkr (@:checkr _cm ?? throw "null pointer dereference")._proxyURL ?? throw "null pointer dereference").scheme?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1857"
        return (@:checkr _cm ?? throw "null pointer dereference")._targetScheme?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _key( _cm:go.Ref<go._internal.net.http.Http_t_connectmethod.T_connectMethod>):go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey {
        @:recv var _cm:go.Ref<go._internal.net.http.Http_t_connectmethod.T_connectMethod> = _cm;
        var _proxyStr = ((go.Go.str() : go.GoString)?.__copy__() : go.GoString);
        var _targetAddr = ((@:checkr _cm ?? throw "null pointer dereference")._targetAddr?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1838"
        if (({
            final value = (@:checkr _cm ?? throw "null pointer dereference")._proxyURL;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            _proxyStr = ((@:checkr _cm ?? throw "null pointer dereference")._proxyURL.string() : go.GoString)?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1840"
            if ((((((@:checkr (@:checkr _cm ?? throw "null pointer dereference")._proxyURL ?? throw "null pointer dereference").scheme == ("http" : go.GoString)) || ((@:checkr (@:checkr _cm ?? throw "null pointer dereference")._proxyURL ?? throw "null pointer dereference").scheme == ("https" : go.GoString)) : Bool)) && ((@:checkr _cm ?? throw "null pointer dereference")._targetScheme == ("http" : go.GoString)) : Bool)) {
                _targetAddr = (go.Go.str() : go.GoString)?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1844"
        return ({ _proxy : _proxyStr?.__copy__(), _scheme : (@:checkr _cm ?? throw "null pointer dereference")._targetScheme?.__copy__(), _addr : _targetAddr?.__copy__(), _onlyH1 : (@:checkr _cm ?? throw "null pointer dereference")._onlyH1 } : go._internal.net.http.Http_t_connectmethodkey.T_connectMethodKey);
    }
    @:keep
    @:tdfield
    static public function _proxyAuth( _cm:go.Ref<go._internal.net.http.Http_t_connectmethod.T_connectMethod>):go.GoString {
        @:recv var _cm:go.Ref<go._internal.net.http.Http_t_connectmethod.T_connectMethod> = _cm;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L860"
        if (({
            final value = (@:checkr _cm ?? throw "null pointer dereference")._proxyURL;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L861"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L863"
        {
            var _u = (@:checkr (@:checkr _cm ?? throw "null pointer dereference")._proxyURL ?? throw "null pointer dereference").user;
            if (({
                final value = _u;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                var _username = (_u.username()?.__copy__() : go.GoString);
                var __tmp__ = _u.password(), _password:go.GoString = __tmp__._0, __12:Bool = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L866"
                return (("Basic " : go.GoString) + go._internal.net.http.Http__basicauth._basicAuth(_username?.__copy__(), _password?.__copy__())?.__copy__() : go.GoString)?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L868"
        return (go.Go.str() : go.GoString)?.__copy__();
    }
}
