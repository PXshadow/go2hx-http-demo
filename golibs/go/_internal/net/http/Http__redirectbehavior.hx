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
function _redirectBehavior(_reqMethod:go.GoString, _resp:go.Ref<go._internal.net.http.Http_response.Response>, _ireq:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.GoString; var _1 : Bool; var _2 : Bool; } {
        var _redirectMethod = ("" : go.GoString), _shouldRedirect = false, _includeBody = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L512"
        {
            final __value__ = (@:checkr _resp ?? throw "null pointer dereference").statusCode;
            if (__value__ == ((301 : go.GoInt)) || __value__ == ((302 : go.GoInt)) || __value__ == ((303 : go.GoInt))) {
                _redirectMethod = _reqMethod?.__copy__();
                _shouldRedirect = true;
                _includeBody = false;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L522"
                if (((_reqMethod != ("GET" : go.GoString)) && (_reqMethod != ("HEAD" : go.GoString)) : Bool)) {
                    _redirectMethod = ("GET" : go.GoString);
                };
            } else if (__value__ == ((307 : go.GoInt)) || __value__ == ((308 : go.GoInt))) {
                _redirectMethod = _reqMethod?.__copy__();
                _shouldRedirect = true;
                _includeBody = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L530"
                if ((((@:checkr _ireq ?? throw "null pointer dereference").getBody == null) && (_ireq._outgoingLength() != (0i64 : go.GoInt64)) : Bool)) {
                    _shouldRedirect = false;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L538"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoString; var _1 : Bool; var _2 : Bool; } = { _0 : _redirectMethod?.__copy__(), _1 : _shouldRedirect, _2 : _includeBody };
            _redirectMethod = __tmp__._0;
            _shouldRedirect = __tmp__._1;
            _includeBody = __tmp__._2;
            __tmp__;
        };
    }
