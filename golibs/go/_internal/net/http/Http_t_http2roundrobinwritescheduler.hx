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
@:structInit @:using(go._internal.net.http.Http_t_http2roundrobinwritescheduler_static_extension.T_http2roundRobinWriteScheduler_static_extension) @:using(go._internal.net.http.Http_t_http2roundrobinwritescheduler_static_extension.T_http2roundRobinWriteScheduler_static_extension) class T_http2roundRobinWriteScheduler {
    public var _control : go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue = ({} : go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue);
    public var _streams : go.GoMap<go.GoUInt32, go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue>> = (null : go.GoMap<go.GoUInt32, go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue>>);
    public var _head : go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue> = (null : go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue>);
    public var _queuePool : go._internal.net.http.Http_t_http2writequeuepool.T_http2writeQueuePool = (new go._internal.net.http.Http_t_http2writequeuepool.T_http2writeQueuePool(0, 0) : go._internal.net.http.Http_t_http2writequeuepool.T_http2writeQueuePool);
    public function new(?_control:go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue, ?_streams:go.GoMap<go.GoUInt32, go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue>>, ?_head:go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue>, ?_queuePool:go._internal.net.http.Http_t_http2writequeuepool.T_http2writeQueuePool) {
        if (_control != null) this._control = _control;
        if (_streams != null) this._streams = _streams;
        if (_head != null) this._head = _head;
        if (_queuePool != null) this._queuePool = _queuePool;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_control", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writequeuedott_http2writequeue.__type__godot_internaldotnetdothttpdotHttp_t_http2writequeuedotT_http2writeQueue }, optional : false }, { name : "_streams", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writequeuedott_http2writequeue.__type__godot_internaldotnetdothttpdotHttp_t_http2writequeuedotT_http2writeQueue }) }) }, optional : false }, { name : "_head", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writequeuedott_http2writequeue.__type__godot_internaldotnetdothttpdotHttp_t_http2writequeuedotT_http2writeQueue }) }, optional : false }, { name : "_queuePool", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writequeuepooldott_http2writequeuepool.__type__godot_internaldotnetdothttpdotHttp_t_http2writequeuepooldotT_http2writeQueuePool }, optional : false }])));
    public function __copy__() {
        return new T_http2roundRobinWriteScheduler(_control, _streams, _head, _queuePool);
    }
}
