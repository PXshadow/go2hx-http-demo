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
@:keep @:allow(go._internal.net.http.Http.T_initALPNRequest_asInterface) class T_initALPNRequest_static_extension {
    @:keep
    @:tdfield
    static public function serveHTTP( _h:go._internal.net.http.Http_t_initalpnrequest.T_initALPNRequest, _rw:go._internal.net.http.Http_responsewriter.ResponseWriter, _req:go.Ref<go._internal.net.http.Http_request.Request>):Void {
        @:recv var _h:go._internal.net.http.Http_t_initalpnrequest.T_initALPNRequest = _h?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3536"
        if (({
            final value = (@:checkr _req ?? throw "null pointer dereference").tLS;
            (value == null || (value : Dynamic).__nil__);
        })) {
            (@:checkr _req ?? throw "null pointer dereference").tLS = (go.Go.setRef((new go._internal.crypto.tls.Tls_connectionstate.ConnectionState() : go._internal.crypto.tls.Tls_connectionstate.ConnectionState), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_connectionstatedotconnectionstate.__type__godot_internaldotcryptodottlsdotTls_connectionstatedotConnectionState })) : go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState>);
            {
                var __tmp__ = _h._c.connectionState()?.__copy__();
                var x = ((@:checkr _req ?? throw "null pointer dereference").tLS : go._internal.crypto.tls.Tls_connectionstate.ConnectionState);
                x.version = __tmp__?.version;
                x.handshakeComplete = __tmp__?.handshakeComplete;
                x.didResume = __tmp__?.didResume;
                x.cipherSuite = __tmp__?.cipherSuite;
                x.negotiatedProtocol = __tmp__?.negotiatedProtocol;
                x.negotiatedProtocolIsMutual = __tmp__?.negotiatedProtocolIsMutual;
                x.serverName = __tmp__?.serverName;
                x.peerCertificates = __tmp__?.peerCertificates;
                x.verifiedChains = __tmp__?.verifiedChains;
                x.signedCertificateTimestamps = __tmp__?.signedCertificateTimestamps;
                x.oCSPResponse = __tmp__?.oCSPResponse;
                x.tLSUnique = __tmp__?.tLSUnique;
                x._ekm = __tmp__?._ekm;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3540"
        if ((@:checkr _req ?? throw "null pointer dereference").body == null) {
            (@:checkr _req ?? throw "null pointer dereference").body = go.Go.asInterface(go._internal.net.http.Http_nobody.noBody, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_nobodydott_nobody.__type__godot_internaldotnetdothttpdotHttp_t_nobodydotT_noBody);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3543"
        if ((@:checkr _req ?? throw "null pointer dereference").remoteAddr == ((go.Go.str() : go.GoString))) {
            (@:checkr _req ?? throw "null pointer dereference").remoteAddr = (_h._c.remoteAddr().string() : go.GoString)?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3546"
        _h._h.serveHTTP(_rw, _req);
    }
    @:keep
    @:tdfield
    static public function baseContext( _h:go._internal.net.http.Http_t_initalpnrequest.T_initALPNRequest):go._internal.context.Context_context.Context {
        @:recv var _h:go._internal.net.http.Http_t_initalpnrequest.T_initALPNRequest = _h?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L3533"
        return _h._ctx;
    }
}
