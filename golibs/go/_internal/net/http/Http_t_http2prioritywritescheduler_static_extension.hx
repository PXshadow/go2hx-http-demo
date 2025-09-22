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
@:keep @:allow(go._internal.net.http.Http.T_http2priorityWriteScheduler_asInterface) class T_http2priorityWriteScheduler_static_extension {
    @:keep
    @:tdfield
    static public function _removeNode( _ws:go.Ref<go._internal.net.http.Http_t_http2prioritywritescheduler.T_http2priorityWriteScheduler>, _n:go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>):Void {
        @:recv var _ws:go.Ref<go._internal.net.http.Http_t_http2prioritywritescheduler.T_http2priorityWriteScheduler> = _ws;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11308"
        {
            var _k = (@:checkr _n ?? throw "null pointer dereference")._kids;
            while (({
                final value = _k;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11309"
                _k._setParent((@:checkr _n ?? throw "null pointer dereference")._parent);
                _k = (@:checkr _k ?? throw "null pointer dereference")._next;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11311"
        _n._setParent(null);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11312"
        if ((@:checkr _ws ?? throw "null pointer dereference")._nodes != null) (@:checkr _ws ?? throw "null pointer dereference")._nodes.__remove__((@:checkr _n ?? throw "null pointer dereference")._id);
    }
    @:keep
    @:tdfield
    static public function _addClosedOrIdleNode( _ws:go.Ref<go._internal.net.http.Http_t_http2prioritywritescheduler.T_http2priorityWriteScheduler>, _list:go.Ref<go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>>, _maxSize:go.GoInt, _n:go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>):Void {
        @:recv var _ws:go.Ref<go._internal.net.http.Http_t_http2prioritywritescheduler.T_http2priorityWriteScheduler> = _ws;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11294"
        if (_maxSize == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11295"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11297"
        if (((_list : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>).length) == (_maxSize)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11299"
            _ws._removeNode(((_list : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>))[(0 : go.GoInt)]);
            var _x = (((_list : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>)).__slice__((1 : go.GoInt)) : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11301"
            (_list : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>).__copyTo__(_x);
            @:_1 (_list : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>).__setData__((((_list : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>)).__slice__(0, (_x.length)) : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>));
        };
        @:_1 (_list : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>).__setData__(((_list : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>).__append__(_n) : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>));
    }
    @:keep
    @:tdfield
    static public function pop( _ws:go.Ref<go._internal.net.http.Http_t_http2prioritywritescheduler.T_http2priorityWriteScheduler>):{ var _0 : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest; var _1 : Bool; } {
        @:recv var _ws:go.Ref<go._internal.net.http.Http_t_http2prioritywritescheduler.T_http2priorityWriteScheduler> = _ws;
        var _wr = ({} : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest), _ok = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11267"
        (@:checkr _ws ?? throw "null pointer dereference")._root._walkReadyInOrder(false, (go.Go.setRef((@:checkr _ws ?? throw "null pointer dereference")._tmp, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritynodedott_http2prioritynode.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritynodedotT_http2priorityNode }) }) })) : go.Ref<go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>>), function(_n:go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>, _openParent:Bool):Bool {
            var _limit = ((2147483647 : go.GoInt32) : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11269"
            if (_openParent) {
                _limit = (@:checkr _ws ?? throw "null pointer dereference")._writeThrottleLimit;
            };
            {
                var __tmp__ = (@:checkr _n ?? throw "null pointer dereference")._q._consume(_limit);
                _wr = @:tmpset0 __tmp__._0?.__copy__();
                _ok = @:tmpset0 __tmp__._1;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11273"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11274"
                return false;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11276"
            _n._addBytes((_wr.dataSize() : go.GoInt64));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11280"
            if (_openParent) {
                (@:checkr _ws ?? throw "null pointer dereference")._writeThrottleLimit = ((@:checkr _ws ?? throw "null pointer dereference")._writeThrottleLimit + ((1024 : go.GoInt32)) : go.GoInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11282"
                if (((@:checkr _ws ?? throw "null pointer dereference")._writeThrottleLimit < (0 : go.GoInt32) : Bool)) {
                    (@:checkr _ws ?? throw "null pointer dereference")._writeThrottleLimit = (2147483647 : go.GoInt32);
                };
            } else if ((@:checkr _ws ?? throw "null pointer dereference")._enableWriteThrottle) {
                (@:checkr _ws ?? throw "null pointer dereference")._writeThrottleLimit = (1024 : go.GoInt32);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11288"
            return true;
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11290"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest; var _1 : Bool; } = { _0 : _wr?.__copy__(), _1 : _ok };
            _wr = __tmp__._0;
            _ok = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function push( _ws:go.Ref<go._internal.net.http.Http_t_http2prioritywritescheduler.T_http2priorityWriteScheduler>, _wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest):Void {
        @:recv var _ws:go.Ref<go._internal.net.http.Http_t_http2prioritywritescheduler.T_http2priorityWriteScheduler> = _ws;
        var _n:go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode> = (null : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11248"
        if (_wr._isControl()) {
            _n = (go.Go.setRef((@:checkr _ws ?? throw "null pointer dereference")._root, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritynodedott_http2prioritynode.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritynodedotT_http2priorityNode })) : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>);
        } else {
            var _id = (_wr.streamID() : go.GoUInt32);
            _n = ((@:checkr _ws ?? throw "null pointer dereference")._nodes[_id] ?? (null : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11253"
            if (({
                final value = _n;
                (value == null || (value : Dynamic).__nil__);
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11257"
                if ((_wr.dataSize() > (0 : go.GoInt) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11258"
                    throw new go.AnyInterface(("add DATA on non-open stream" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                };
                _n = (go.Go.setRef((@:checkr _ws ?? throw "null pointer dereference")._root, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritynodedott_http2prioritynode.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritynodedotT_http2priorityNode })) : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11263"
        (@:checkr _n ?? throw "null pointer dereference")._q._push(_wr?.__copy__());
    }
    @:keep
    @:tdfield
    static public function adjustStream( _ws:go.Ref<go._internal.net.http.Http_t_http2prioritywritescheduler.T_http2priorityWriteScheduler>, _streamID:go.GoUInt32, _priority:go._internal.net.http.Http_t_http2priorityparam.T_http2PriorityParam):Void {
        @:recv var _ws:go.Ref<go._internal.net.http.Http_t_http2prioritywritescheduler.T_http2priorityWriteScheduler> = _ws;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11176"
        if (_streamID == ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11177"
            throw new go.AnyInterface(("adjustPriority on root" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _n = ((@:checkr _ws ?? throw "null pointer dereference")._nodes[_streamID] ?? (null : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11184"
        if (({
            final value = _n;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11185"
            if (((_streamID <= (@:checkr _ws ?? throw "null pointer dereference")._maxID : Bool) || ((@:checkr _ws ?? throw "null pointer dereference")._maxIdleNodesInTree == (0 : go.GoInt)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11186"
                return;
            };
            (@:checkr _ws ?? throw "null pointer dereference")._maxID = _streamID;
            _n = (go.Go.setRef(({ _q : ((@:checkr _ws ?? throw "null pointer dereference")._queuePool._get() : go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue)?.__copy__(), _id : _streamID, _weight : (15 : go.GoUInt8), _state : (2 : go._internal.net.http.Http_t_http2prioritynodestate.T_http2priorityNodeState) } : go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritynodedott_http2prioritynode.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritynodedotT_http2priorityNode })) : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11195"
            _n._setParent((go.Go.setRef((@:checkr _ws ?? throw "null pointer dereference")._root, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritynodedott_http2prioritynode.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritynodedotT_http2priorityNode })) : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>));
            (@:checkr _ws ?? throw "null pointer dereference")._nodes[_streamID] = _n;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11197"
            _ws._addClosedOrIdleNode((go.Go.setRef((@:checkr _ws ?? throw "null pointer dereference")._idleNodes, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritynodedott_http2prioritynode.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritynodedotT_http2priorityNode }) }) })) : go.Ref<go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>>), (@:checkr _ws ?? throw "null pointer dereference")._maxIdleNodesInTree, _n);
        };
        var _parent = ((@:checkr _ws ?? throw "null pointer dereference")._nodes[_priority.streamDep] ?? (null : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11203"
        if (({
            final value = _parent;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11204"
            _n._setParent((go.Go.setRef((@:checkr _ws ?? throw "null pointer dereference")._root, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritynodedott_http2prioritynode.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritynodedotT_http2priorityNode })) : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>));
            (@:checkr _n ?? throw "null pointer dereference")._weight = (15 : go.GoUInt8);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11206"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11210"
        if (_n == (_parent)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11211"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11221"
        {
            var _x = (@:checkr _parent ?? throw "null pointer dereference")._parent;
            while (({
                final value = _x;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11222"
                if (_x == (_n)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11223"
                    _parent._setParent((@:checkr _n ?? throw "null pointer dereference")._parent);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11224"
                    break;
                };
                _x = (@:checkr _x ?? throw "null pointer dereference")._parent;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11231"
        if (_priority.exclusive) {
            var _k = (@:checkr _parent ?? throw "null pointer dereference")._kids;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11233"
            while (({
                final value = _k;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                var _next = (@:checkr _k ?? throw "null pointer dereference")._next;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11235"
                if (_k != (_n)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11236"
                    _k._setParent(_n);
                };
                _k = _next;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11242"
        _n._setParent(_parent);
        (@:checkr _n ?? throw "null pointer dereference")._weight = _priority.weight;
    }
    @:keep
    @:tdfield
    static public function closeStream( _ws:go.Ref<go._internal.net.http.Http_t_http2prioritywritescheduler.T_http2priorityWriteScheduler>, _streamID:go.GoUInt32):Void {
        @:recv var _ws:go.Ref<go._internal.net.http.Http_t_http2prioritywritescheduler.T_http2priorityWriteScheduler> = _ws;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11151"
        if (_streamID == ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11152"
            throw new go.AnyInterface(("violation of WriteScheduler interface: cannot close stream 0" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11154"
        if (({
            final value = ((@:checkr _ws ?? throw "null pointer dereference")._nodes[_streamID] ?? (null : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>));
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11155"
            throw new go.AnyInterface(go._internal.fmt.Fmt_sprintf.sprintf(("violation of WriteScheduler interface: unknown stream %d" : go.GoString), new go.AnyInterface(_streamID, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint32_kind)))), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11157"
        if ((@:checkr ((@:checkr _ws ?? throw "null pointer dereference")._nodes[_streamID] ?? (null : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>)) ?? throw "null pointer dereference")._state != ((0 : go._internal.net.http.Http_t_http2prioritynodestate.T_http2priorityNodeState))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11158"
            throw new go.AnyInterface(go._internal.fmt.Fmt_sprintf.sprintf(("violation of WriteScheduler interface: stream %d already closed" : go.GoString), new go.AnyInterface(_streamID, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint32_kind)))), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        var _n = ((@:checkr _ws ?? throw "null pointer dereference")._nodes[_streamID] ?? (null : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>));
        (@:checkr _n ?? throw "null pointer dereference")._state = (1 : go._internal.net.http.Http_t_http2prioritynodestate.T_http2priorityNodeState);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11163"
        _n._addBytes(-(@:checkr _n ?? throw "null pointer dereference")._bytes);
        var _q = ((@:checkr _n ?? throw "null pointer dereference")._q?.__copy__() : go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11166"
        (@:checkr _ws ?? throw "null pointer dereference")._queuePool._put((go.Go.setRef(_q, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writequeuedott_http2writequeue.__type__godot_internaldotnetdothttpdotHttp_t_http2writequeuedotT_http2writeQueue })) : go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue>));
        (@:checkr _n ?? throw "null pointer dereference")._q._s = (null : go.Slice<go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11168"
        if (((@:checkr _ws ?? throw "null pointer dereference")._maxClosedNodesInTree > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11169"
            _ws._addClosedOrIdleNode((go.Go.setRef((@:checkr _ws ?? throw "null pointer dereference")._closedNodes, go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritynodedott_http2prioritynode.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritynodedotT_http2priorityNode }) }) })) : go.Ref<go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>>), (@:checkr _ws ?? throw "null pointer dereference")._maxClosedNodesInTree, _n);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11171"
            _ws._removeNode(_n);
        };
    }
    @:keep
    @:tdfield
    static public function openStream( _ws:go.Ref<go._internal.net.http.Http_t_http2prioritywritescheduler.T_http2priorityWriteScheduler>, _streamID:go.GoUInt32, _options:go._internal.net.http.Http_t_http2openstreamoptions.T_http2OpenStreamOptions):Void {
        @:recv var _ws:go.Ref<go._internal.net.http.Http_t_http2prioritywritescheduler.T_http2priorityWriteScheduler> = _ws;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11121"
        {
            var _curr = ((@:checkr _ws ?? throw "null pointer dereference")._nodes[_streamID] ?? (null : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>));
            if (({
                final value = _curr;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11122"
                if ((@:checkr _curr ?? throw "null pointer dereference")._state != ((2 : go._internal.net.http.Http_t_http2prioritynodestate.T_http2priorityNodeState))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11123"
                    throw new go.AnyInterface(go._internal.fmt.Fmt_sprintf.sprintf(("stream %d already opened" : go.GoString), new go.AnyInterface(_streamID, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint32_kind)))), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
                };
                (@:checkr _curr ?? throw "null pointer dereference")._state = (0 : go._internal.net.http.Http_t_http2prioritynodestate.T_http2priorityNodeState);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11126"
                return;
            };
        };
        var _parent = ((@:checkr _ws ?? throw "null pointer dereference")._nodes[_options.pusherID] ?? (null : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11134"
        if (({
            final value = _parent;
            (value == null || (value : Dynamic).__nil__);
        })) {
            _parent = (go.Go.setRef((@:checkr _ws ?? throw "null pointer dereference")._root, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritynodedott_http2prioritynode.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritynodedotT_http2priorityNode })) : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>);
        };
        var _n = (go.Go.setRef(({ _q : ((@:checkr _ws ?? throw "null pointer dereference")._queuePool._get() : go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue)?.__copy__(), _id : _streamID, _weight : (15 : go.GoUInt8), _state : (0 : go._internal.net.http.Http_t_http2prioritynodestate.T_http2priorityNodeState) } : go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2prioritynodedott_http2prioritynode.__type__godot_internaldotnetdothttpdotHttp_t_http2prioritynodedotT_http2priorityNode })) : go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11143"
        _n._setParent(_parent);
        (@:checkr _ws ?? throw "null pointer dereference")._nodes[_streamID] = _n;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11145"
        if ((_streamID > (@:checkr _ws ?? throw "null pointer dereference")._maxID : Bool)) {
            (@:checkr _ws ?? throw "null pointer dereference")._maxID = _streamID;
        };
    }
}
