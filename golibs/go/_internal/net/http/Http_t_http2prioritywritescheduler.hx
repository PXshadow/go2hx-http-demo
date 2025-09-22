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
@:structInit @:using(go._internal.net.http.Http_t_http2prioritywritescheduler_static_extension.T_http2priorityWriteScheduler_static_extension) @:using(go._internal.net.http.Http_t_http2prioritywritescheduler_static_extension.T_http2priorityWriteScheduler_static_extension) class T_http2priorityWriteScheduler {
    public var _root : go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode = ({} : go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode);
    public var _nodes : go.GoMap<go.GoUInt32, go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>> = (null : go.GoMap<go.GoUInt32, go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>);
    public var _maxID : go.GoUInt32 = 0;
    public var _closedNodes : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>> = (null : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>);
    public var _idleNodes : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>> = (null : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>);
    public var _maxClosedNodesInTree : go.GoInt = 0;
    public var _maxIdleNodesInTree : go.GoInt = 0;
    public var _writeThrottleLimit : go.GoInt32 = 0;
    public var _enableWriteThrottle : Bool = false;
    public var _tmp : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>> = (null : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>);
    public var _queuePool : go._internal.net.http.Http_t_http2writequeuepool.T_http2writeQueuePool = (new go._internal.net.http.Http_t_http2writequeuepool.T_http2writeQueuePool(0, 0) : go._internal.net.http.Http_t_http2writequeuepool.T_http2writeQueuePool);
    public function new(?_root:go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode, ?_nodes:go.GoMap<go.GoUInt32, go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>, ?_maxID:go.GoUInt32, ?_closedNodes:go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>, ?_idleNodes:go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>, ?_maxClosedNodesInTree:go.GoInt, ?_maxIdleNodesInTree:go.GoInt, ?_writeThrottleLimit:go.GoInt32, ?_enableWriteThrottle:Bool, ?_tmp:go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>, ?_queuePool:go._internal.net.http.Http_t_http2writequeuepool.T_http2writeQueuePool) {
        if (_root != null) this._root = _root;
        if (_nodes != null) this._nodes = _nodes;
        if (_maxID != null) this._maxID = _maxID;
        if (_closedNodes != null) this._closedNodes = _closedNodes;
        if (_idleNodes != null) this._idleNodes = _idleNodes;
        if (_maxClosedNodesInTree != null) this._maxClosedNodesInTree = _maxClosedNodesInTree;
        if (_maxIdleNodesInTree != null) this._maxIdleNodesInTree = _maxIdleNodesInTree;
        if (_writeThrottleLimit != null) this._writeThrottleLimit = _writeThrottleLimit;
        if (_enableWriteThrottle != null) this._enableWriteThrottle = _enableWriteThrottle;
        if (_tmp != null) this._tmp = _tmp;
        if (_queuePool != null) this._queuePool = _queuePool;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "_root", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritynodedott_http2prioritynode.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritynodedotT_http2priorityNode }, optional : false },
{ name : "_nodes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritynodedott_http2prioritynode.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritynodedotT_http2priorityNode }) }) }, optional : false },
{ name : "_maxID", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_closedNodes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritynodedott_http2prioritynode.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritynodedotT_http2priorityNode }) }) }, optional : false },
{ name : "_idleNodes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritynodedott_http2prioritynode.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritynodedotT_http2priorityNode }) }) }, optional : false },
{ name : "_maxClosedNodesInTree", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_maxIdleNodesInTree", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false },
{ name : "_writeThrottleLimit", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int32_kind) }, optional : false },
{ name : "_enableWriteThrottle", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_tmp", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritynodedott_http2prioritynode.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritynodedotT_http2priorityNode }) }) }, optional : false },
{ name : "_queuePool", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writequeuepooldott_http2writequeuepool.__type__godot_internaldotnetdothttpdotHttp_t_http2writequeuepooldotT_http2writeQueuePool }, optional : false }])));
    public function __copy__() {
        return new T_http2priorityWriteScheduler(
_root,
_nodes,
_maxID,
_closedNodes,
_idleNodes,
_maxClosedNodesInTree,
_maxIdleNodesInTree,
_writeThrottleLimit,
_enableWriteThrottle,
_tmp,
_queuePool);
    }
}
