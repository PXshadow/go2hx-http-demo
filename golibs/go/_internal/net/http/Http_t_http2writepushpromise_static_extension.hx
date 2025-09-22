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
@:keep @:allow(go._internal.net.http.Http.T_http2writePushPromise_asInterface) class T_http2writePushPromise_static_extension {
    @:keep
    @:tdfield
    static public function _writeHeaderBlock( _w:go.Ref<go._internal.net.http.Http_t_http2writepushpromise.T_http2writePushPromise>, _ctx:go._internal.net.http.Http_t_http2writecontext.T_http2writeContext, _frag:go.Slice<go.GoUInt8>, _firstFrag:Bool, _lastFrag:Bool):go.Error {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_http2writepushpromise.T_http2writePushPromise> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10542"
        if (_firstFrag) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10543"
            return _ctx.framer().writePushPromise(({ streamID : (@:checkr _w ?? throw "null pointer dereference")._streamID, promiseID : (@:checkr _w ?? throw "null pointer dereference")._promisedID, blockFragment : _frag, endHeaders : _lastFrag } : go._internal.net.http.Http_t_http2pushpromiseparam.T_http2PushPromiseParam));
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10550"
            return _ctx.framer().writeContinuation((@:checkr _w ?? throw "null pointer dereference")._streamID, _lastFrag, _frag);
        };
    }
    @:keep
    @:tdfield
    static public function _writeFrame( _w:go.Ref<go._internal.net.http.Http_t_http2writepushpromise.T_http2writePushPromise>, _ctx:go._internal.net.http.Http_t_http2writecontext.T_http2writeContext):go.Error {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_http2writepushpromise.T_http2writePushPromise> = _w;
        var __tmp__ = _ctx.headerEncoder(), _enc:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_encoder.Encoder> = __tmp__._0, _buf:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10525"
        _buf.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10527"
        go._internal.net.http.Http__http2enckv._http2encKV(_enc, (":method" : go.GoString), (@:checkr _w ?? throw "null pointer dereference")._method?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10528"
        go._internal.net.http.Http__http2enckv._http2encKV(_enc, (":scheme" : go.GoString), (@:checkr (@:checkr _w ?? throw "null pointer dereference")._url ?? throw "null pointer dereference").scheme?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10529"
        go._internal.net.http.Http__http2enckv._http2encKV(_enc, (":authority" : go.GoString), (@:checkr (@:checkr _w ?? throw "null pointer dereference")._url ?? throw "null pointer dereference").host?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10530"
        go._internal.net.http.Http__http2enckv._http2encKV(_enc, (":path" : go.GoString), (@:checkr _w ?? throw "null pointer dereference")._url.requestURI()?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10531"
        go._internal.net.http.Http__http2encodeheaders._http2encodeHeaders(_enc, (@:checkr _w ?? throw "null pointer dereference")._h, (null : go.Slice<go.GoString>));
        var _headerBlock = _buf.bytes();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10534"
        if ((_headerBlock.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10535"
            throw new go.AnyInterface(("unexpected empty hpack" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10538"
        return go._internal.net.http.Http__http2splitheaderblock._http2splitHeaderBlock(_ctx, _headerBlock, _w._writeHeaderBlock);
    }
    @:keep
    @:tdfield
    static public function _staysWithinBuffer( _w:go.Ref<go._internal.net.http.Http_t_http2writepushpromise.T_http2writePushPromise>, _max:go.GoInt):Bool {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_http2writepushpromise.T_http2writePushPromise> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10520"
        return false;
    }
}
