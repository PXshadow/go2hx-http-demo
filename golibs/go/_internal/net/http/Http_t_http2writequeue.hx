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
@:structInit @:using(go._internal.net.http.Http_t_http2writequeue_static_extension.T_http2writeQueue_static_extension) @:using(go._internal.net.http.Http_t_http2writequeue_static_extension.T_http2writeQueue_static_extension) class T_http2writeQueue {
    public var _s : go.Slice<go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest> = (null : go.Slice<go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest>);
    public var _prev : go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue> = (null : go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue>);
    public var _next : go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue> = (null : go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue>);
    public function new(?_s:go.Slice<go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest>, ?_prev:go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue>, ?_next:go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue>) {
        if (_s != null) this._s = _s;
        if (_prev != null) this._prev = _prev;
        if (_next != null) this._next = _next;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_s", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framewriterequestdott_http2framewriterequest.__type__godot_internaldotnetdothttpdotHttp_t_http2framewriterequestdotT_http2FrameWriteRequest }) }, optional : false }, { name : "_prev", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writequeuedott_http2writequeue.__type__godot_internaldotnetdothttpdotHttp_t_http2writequeuedotT_http2writeQueue }) }, optional : false }, { name : "_next", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writequeuedott_http2writequeue.__type__godot_internaldotnetdothttpdotHttp_t_http2writequeuedotT_http2writeQueue }) }, optional : false }])));
    public function __copy__() {
        return new T_http2writeQueue(_s, _prev, _next);
    }
}
