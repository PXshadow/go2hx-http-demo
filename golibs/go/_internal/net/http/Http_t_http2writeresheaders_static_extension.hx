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
@:keep @:allow(go._internal.net.http.Http.T_http2writeResHeaders_asInterface) class T_http2writeResHeaders_static_extension {
    @:keep
    @:tdfield
    static public function _writeHeaderBlock( _w:go.Ref<go._internal.net.http.Http_t_http2writeresheaders.T_http2writeResHeaders>, _ctx:go._internal.net.http.Http_t_http2writecontext.T_http2writeContext, _frag:go.Slice<go.GoUInt8>, _firstFrag:Bool, _lastFrag:Bool):go.Error {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_http2writeresheaders.T_http2writeResHeaders> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10493"
        if (_firstFrag) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10494"
            return _ctx.framer().writeHeaders(({ streamID : (@:checkr _w ?? throw "null pointer dereference")._streamID, blockFragment : _frag, endStream : (@:checkr _w ?? throw "null pointer dereference")._endStream, endHeaders : _lastFrag } : go._internal.net.http.Http_t_http2headersframeparam.T_http2HeadersFrameParam));
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10501"
            return _ctx.framer().writeContinuation((@:checkr _w ?? throw "null pointer dereference")._streamID, _lastFrag, _frag);
        };
    }
    @:keep
    @:tdfield
    static public function _writeFrame( _w:go.Ref<go._internal.net.http.Http_t_http2writeresheaders.T_http2writeResHeaders>, _ctx:go._internal.net.http.Http_t_http2writecontext.T_http2writeContext):go.Error {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_http2writeresheaders.T_http2writeResHeaders> = _w;
        var __tmp__ = _ctx.headerEncoder(), _enc:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_encoder.Encoder> = __tmp__._0, _buf:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10466"
        _buf.reset();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10468"
        if ((@:checkr _w ?? throw "null pointer dereference")._httpResCode != ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10469"
            go._internal.net.http.Http__http2enckv._http2encKV(_enc, (":status" : go.GoString), go._internal.net.http.Http__http2httpcodestring._http2httpCodeString((@:checkr _w ?? throw "null pointer dereference")._httpResCode)?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10472"
        go._internal.net.http.Http__http2encodeheaders._http2encodeHeaders(_enc, (@:checkr _w ?? throw "null pointer dereference")._h, (@:checkr _w ?? throw "null pointer dereference")._trailers);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10474"
        if ((@:checkr _w ?? throw "null pointer dereference")._contentType != ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10475"
            go._internal.net.http.Http__http2enckv._http2encKV(_enc, ("content-type" : go.GoString), (@:checkr _w ?? throw "null pointer dereference")._contentType?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10477"
        if ((@:checkr _w ?? throw "null pointer dereference")._contentLength != ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10478"
            go._internal.net.http.Http__http2enckv._http2encKV(_enc, ("content-length" : go.GoString), (@:checkr _w ?? throw "null pointer dereference")._contentLength?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10480"
        if ((@:checkr _w ?? throw "null pointer dereference")._date != ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10481"
            go._internal.net.http.Http__http2enckv._http2encKV(_enc, ("date" : go.GoString), (@:checkr _w ?? throw "null pointer dereference")._date?.__copy__());
        };
        var _headerBlock = _buf.bytes();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10485"
        if (((_headerBlock.length == (0 : go.GoInt)) && ((@:checkr _w ?? throw "null pointer dereference")._trailers == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10486"
            throw new go.AnyInterface(("unexpected empty hpack" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10489"
        return go._internal.net.http.Http__http2splitheaderblock._http2splitHeaderBlock(_ctx, _headerBlock, _w._writeHeaderBlock);
    }
    @:keep
    @:tdfield
    static public function _staysWithinBuffer( _w:go.Ref<go._internal.net.http.Http_t_http2writeresheaders.T_http2writeResHeaders>, _max:go.GoInt):Bool {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_http2writeresheaders.T_http2writeResHeaders> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10461"
        return false;
    }
}
