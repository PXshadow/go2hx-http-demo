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
function _http2checkConnHeaders(_req:go.Ref<go._internal.net.http.Http_request.Request>):go.Error {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8264"
        {
            var _v = ((@:checkr _req ?? throw "null pointer dereference").header.get(("Upgrade" : go.GoString))?.__copy__() : go.GoString);
            if (_v != ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8265"
                return go._internal.fmt.Fmt_errorf.errorf(("http2: invalid Upgrade request header: %q" : go.GoString), new go.AnyInterface(((@:checkr _req ?? throw "null pointer dereference").header[("Upgrade" : go.GoString)] ?? (null : go.Slice<go.GoString>)), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }))));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8267"
        {
            var _vv = ((@:checkr _req ?? throw "null pointer dereference").header[("Transfer-Encoding" : go.GoString)] ?? (null : go.Slice<go.GoString>));
            if ((((_vv.length) > (0 : go.GoInt) : Bool) && ((((_vv.length) > (1 : go.GoInt) : Bool) || (_vv[(0 : go.GoInt)] != ((go.Go.str() : go.GoString)) && _vv[(0 : go.GoInt)] != (("chunked" : go.GoString)) : Bool) : Bool)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8268"
                return go._internal.fmt.Fmt_errorf.errorf(("http2: invalid Transfer-Encoding request header: %q" : go.GoString), new go.AnyInterface(_vv, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }))));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8270"
        {
            var _vv = ((@:checkr _req ?? throw "null pointer dereference").header[("Connection" : go.GoString)] ?? (null : go.Slice<go.GoString>));
            if ((((_vv.length) > (0 : go.GoInt) : Bool) && ((((_vv.length) > (1 : go.GoInt) : Bool) || ((_vv[(0 : go.GoInt)] != ((go.Go.str() : go.GoString)) && !go._internal.net.http.Http__http2asciiequalfold._http2asciiEqualFold(_vv[(0 : go.GoInt)]?.__copy__(), ("close" : go.GoString)) : Bool) && !go._internal.net.http.Http__http2asciiequalfold._http2asciiEqualFold(_vv[(0 : go.GoInt)]?.__copy__(), ("keep-alive" : go.GoString)) : Bool) : Bool)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8271"
                return go._internal.fmt.Fmt_errorf.errorf(("http2: invalid Connection request header: %q" : go.GoString), new go.AnyInterface(_vv, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }))));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L8273"
        return (null : go.Error);
    }
