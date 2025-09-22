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
class T_http2priorityWriteScheduler_asInterface {
    @:keep
    public dynamic function _removeNode(_n:go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>):Void @:_0 __self__.value._removeNode(_n);
    @:keep
    public dynamic function _addClosedOrIdleNode(_list:go.Ref<go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>>, _maxSize:go.GoInt, _n:go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>):Void @:_0 __self__.value._addClosedOrIdleNode(_list, _maxSize, _n);
    @:keep
    public dynamic function pop():{ var _0 : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest; var _1 : Bool; } return @:_0 __self__.value.pop();
    @:keep
    public dynamic function push(_wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest):Void @:_0 __self__.value.push(_wr);
    @:keep
    public dynamic function adjustStream(_streamID:go.GoUInt32, _priority:go._internal.net.http.Http_t_http2priorityparam.T_http2PriorityParam):Void @:_0 __self__.value.adjustStream(_streamID, _priority);
    @:keep
    public dynamic function closeStream(_streamID:go.GoUInt32):Void @:_0 __self__.value.closeStream(_streamID);
    @:keep
    public dynamic function openStream(_streamID:go.GoUInt32, _options:go._internal.net.http.Http_t_http2openstreamoptions.T_http2OpenStreamOptions):Void @:_0 __self__.value.openStream(_streamID, _options);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.http.Http_t_http2prioritywriteschedulerpointer.T_http2priorityWriteSchedulerPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
