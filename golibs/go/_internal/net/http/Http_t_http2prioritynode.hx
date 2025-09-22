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
@:structInit @:using(go._internal.net.http.Http_t_http2prioritynode_static_extension.T_http2priorityNode_static_extension) @:using(go._internal.net.http.Http_t_http2prioritynode_static_extension.T_http2priorityNode_static_extension) class T_http2priorityNode {
    public var _q : go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue = ({} : go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue);
    public var _id : go.GoUInt32 = 0;
    public var _weight : go.GoUInt8 = 0;
    public var _state : go._internal.net.http.Http_t_http2prioritynodestate.T_http2priorityNodeState = ((0 : go.GoInt) : go._internal.net.http.Http_t_http2prioritynodestate.T_http2priorityNodeState);
    public var _bytes : go.GoInt64 = 0;
    public var _subtreeBytes : go.GoInt64 = 0;
    public var _parent : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode> = (null : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>);
    public var _kids : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode> = (null : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>);
    public var _prev : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode> = (null : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>);
    public var _next : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode> = (null : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>);
    public function new(?_q:go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue, ?_id:go.GoUInt32, ?_weight:go.GoUInt8, ?_state:go._internal.net.http.Http_t_http2prioritynodestate.T_http2priorityNodeState, ?_bytes:go.GoInt64, ?_subtreeBytes:go.GoInt64, ?_parent:go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>, ?_kids:go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>, ?_prev:go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>, ?_next:go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>) {
        if (_q != null) this._q = _q;
        if (_id != null) this._id = _id;
        if (_weight != null) this._weight = _weight;
        if (_state != null) this._state = _state;
        if (_bytes != null) this._bytes = _bytes;
        if (_subtreeBytes != null) this._subtreeBytes = _subtreeBytes;
        if (_parent != null) this._parent = _parent;
        if (_kids != null) this._kids = _kids;
        if (_prev != null) this._prev = _prev;
        if (_next != null) this._next = _next;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_q", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writequeuedott_http2writequeue.__type__godot_internaldotnetdothttpdotHttp_t_http2writequeuedotT_http2writeQueue }, optional : false }, { name : "_id", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "_weight", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, optional : false }, { name : "_state", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritynodestatedott_http2prioritynodestate.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritynodestatedotT_http2priorityNodeState }, optional : false }, { name : "_bytes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "_subtreeBytes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "_parent", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritynodedott_http2prioritynode.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritynodedotT_http2priorityNode }) }, optional : false }, { name : "_kids", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritynodedott_http2prioritynode.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritynodedotT_http2priorityNode }) }, optional : false }, { name : "_prev", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritynodedott_http2prioritynode.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritynodedotT_http2priorityNode }) }, optional : false }, { name : "_next", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritynodedott_http2prioritynode.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritynodedotT_http2priorityNode }) }, optional : false }])));
    public function __copy__() {
        return new T_http2priorityNode(_q, _id, _weight, _state, _bytes, _subtreeBytes, _parent, _kids, _prev, _next);
    }
}
