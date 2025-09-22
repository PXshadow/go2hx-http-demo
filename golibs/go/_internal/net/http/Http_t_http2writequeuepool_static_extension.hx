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
@:keep @:allow(go._internal.net.http.Http.T_http2writeQueuePool_asInterface) class T_http2writeQueuePool_static_extension {
    @:keep
    @:tdfield
    static public function _get( _p:go.Ref<go._internal.net.http.Http_t_http2writequeuepool.T_http2writeQueuePool>):go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue> {
        @:recv var _p:go.Ref<go._internal.net.http.Http_t_http2writequeuepool.T_http2writeQueuePool> = _p;
        var _ln = ((_p : go._internal.net.http.Http_t_http2writequeuepool.T_http2writeQueuePool).length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10863"
        if (_ln == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10864"
            return (go.Go.setRef(({} : go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writequeuedott_http2writequeue.__type__godot_internaldotnetdothttpdotHttp_t_http2writequeuedotT_http2writeQueue })) : go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue>);
        };
        var _x = (_ln - (1 : go.GoInt) : go.GoInt);
        var _q = ((_p : go._internal.net.http.Http_t_http2writequeuepool.T_http2writeQueuePool))[(_x : go.GoInt)];
        ((_p : go._internal.net.http.Http_t_http2writequeuepool.T_http2writeQueuePool))[(_x : go.GoInt)] = null;
        @:_1 (_p : go._internal.net.http.Http_t_http2writequeuepool.T_http2writeQueuePool).__setData__((((_p : go._internal.net.http.Http_t_http2writequeuepool.T_http2writeQueuePool)).__slice__(0, _x) : go._internal.net.http.Http_t_http2writequeuepool.T_http2writeQueuePool));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10870"
        return _q;
    }
    @:keep
    @:tdfield
    static public function _put( _p:go.Ref<go._internal.net.http.Http_t_http2writequeuepool.T_http2writeQueuePool>, _q:go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue>):Void {
        @:recv var _p:go.Ref<go._internal.net.http.Http_t_http2writequeuepool.T_http2writeQueuePool> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10853"
        if ((@:checkr _q ?? throw "null pointer dereference")._s != null) for (_i => _ in (@:checkr _q ?? throw "null pointer dereference")._s) {
            (@:checkr _q ?? throw "null pointer dereference")._s[(_i : go.GoInt)] = (new go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest() : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest);
        };
        (@:checkr _q ?? throw "null pointer dereference")._s = ((@:checkr _q ?? throw "null pointer dereference")._s.__slice__(0, (0 : go.GoInt)) : go.Slice<go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest>);
        @:_1 (_p : go._internal.net.http.Http_t_http2writequeuepool.T_http2writeQueuePool).__setData__(((_p : go._internal.net.http.Http_t_http2writequeuepool.T_http2writeQueuePool).__append__(_q) : go._internal.net.http.Http_t_http2writequeuepool.T_http2writeQueuePool));
    }
}
