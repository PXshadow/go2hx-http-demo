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
@:keep @:allow(go._internal.net.http.Http.T_http2writeQueue_asInterface) class T_http2writeQueue_static_extension {
    @:keep
    @:tdfield
    static public function _consume( _q:go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue>, _n:go.GoInt32):{ var _0 : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest; var _1 : Bool; } {
        @:recv var _q:go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue> = _q;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10832"
        if (((@:checkr _q ?? throw "null pointer dereference")._s.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10833"
            return { _0 : (new go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest() : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest), _1 : false };
        };
        var __tmp__ = (@:checkr _q ?? throw "null pointer dereference")._s[(0 : go.GoInt)].consume(_n), _consumed:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest = __tmp__._0, _rest:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest = __tmp__._1, _numresult:go.GoInt = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10836"
        {
            final __value__ = _numresult;
            if (__value__ == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10838"
                return { _0 : (new go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest() : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest), _1 : false };
            } else if (__value__ == ((1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10840"
                _q._shift();
            } else if (__value__ == ((2 : go.GoInt))) {
                (@:checkr _q ?? throw "null pointer dereference")._s[(0 : go.GoInt)] = _rest?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10844"
        return { _0 : _consumed?.__copy__(), _1 : true };
    }
    @:keep
    @:tdfield
    static public function _shift( _q:go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue>):go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest {
        @:recv var _q:go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue> = _q;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10816"
        if (((@:checkr _q ?? throw "null pointer dereference")._s.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10817"
            throw new go.AnyInterface(("invalid use of queue" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _wr = ((@:checkr _q ?? throw "null pointer dereference")._s[(0 : go.GoInt)] : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10821"
        (@:checkr _q ?? throw "null pointer dereference")._s.__copyTo__(((@:checkr _q ?? throw "null pointer dereference")._s.__slice__((1 : go.GoInt)) : go.Slice<go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest>));
        (@:checkr _q ?? throw "null pointer dereference")._s[(((@:checkr _q ?? throw "null pointer dereference")._s.length) - (1 : go.GoInt) : go.GoInt)] = (new go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest() : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest);
        (@:checkr _q ?? throw "null pointer dereference")._s = ((@:checkr _q ?? throw "null pointer dereference")._s.__slice__(0, (((@:checkr _q ?? throw "null pointer dereference")._s.length) - (1 : go.GoInt) : go.GoInt)) : go.Slice<go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10824"
        return _wr?.__copy__();
    }
    @:keep
    @:tdfield
    static public function _push( _q:go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue>, _wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest):Void {
        @:recv var _q:go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue> = _q;
        (@:checkr _q ?? throw "null pointer dereference")._s = ((@:checkr _q ?? throw "null pointer dereference")._s.__append__(_wr?.__copy__()) : go.Slice<go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest>);
    }
    @:keep
    @:tdfield
    static public function _empty( _q:go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue>):Bool {
        @:recv var _q:go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue> = _q;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10809"
        return ((@:checkr _q ?? throw "null pointer dereference")._s.length) == ((0 : go.GoInt));
    }
}
