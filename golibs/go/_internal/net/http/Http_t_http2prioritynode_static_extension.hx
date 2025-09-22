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
@:keep @:allow(go._internal.net.http.Http.T_http2priorityNode_asInterface) class T_http2priorityNode_static_extension {
    @:keep
    @:tdfield
    static public function _walkReadyInOrder( _n:go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>, _openParent:Bool, _tmp:go.Ref<go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>>, _f:(go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>, Bool) -> Bool):Bool {
        @:recv var _n:go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode> = _n;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11018"
        if ((!(@:checkr _n ?? throw "null pointer dereference")._q._empty() && _f(_n, _openParent) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11019"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11021"
        if (({
            final value = (@:checkr _n ?? throw "null pointer dereference")._kids;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11022"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11027"
        if ((@:checkr _n ?? throw "null pointer dereference")._id != ((0u32 : go.GoUInt32))) {
            _openParent = (_openParent || ((@:checkr _n ?? throw "null pointer dereference")._state == (0 : go._internal.net.http.Http_t_http2prioritynodestate.T_http2priorityNodeState)) : Bool);
        };
        var _w = ((@:checkr (@:checkr _n ?? throw "null pointer dereference")._kids ?? throw "null pointer dereference")._weight : go.GoUInt8);
        var _needSort = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11036"
        {
            var _k = (@:checkr (@:checkr _n ?? throw "null pointer dereference")._kids ?? throw "null pointer dereference")._next;
            while (({
                final value = _k;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11037"
                if ((@:checkr _k ?? throw "null pointer dereference")._weight != (_w)) {
                    _needSort = true;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11039"
                    break;
                };
                _k = (@:checkr _k ?? throw "null pointer dereference")._next;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11042"
        if (!_needSort) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11043"
            {
                var _k = (@:checkr _n ?? throw "null pointer dereference")._kids;
                while (({
                    final value = _k;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                })) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11044"
                    if (_k._walkReadyInOrder(_openParent, _tmp, _f)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11045"
                        return true;
                    };
                    _k = (@:checkr _k ?? throw "null pointer dereference")._next;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11048"
            return false;
        };
        @:_1 (_tmp : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>).__setData__((((_tmp : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>)).__slice__(0, (0 : go.GoInt)) : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11054"
        while (({
            final value = (@:checkr _n ?? throw "null pointer dereference")._kids;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            @:_1 (_tmp : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>).__setData__(((_tmp : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>).__append__((@:checkr _n ?? throw "null pointer dereference")._kids) : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11056"
            (@:checkr _n ?? throw "null pointer dereference")._kids._setParent(null);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11058"
        go._internal.sort.Sort_sort.sort(go.Go.asInterface(((_tmp : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>) : go._internal.net.http.Http_t_http2sortprioritynodesiblings.T_http2sortPriorityNodeSiblings), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2sortprioritynodesiblingsdott_http2sortprioritynodesiblings.__type__godot_internaldotnetdothttpdotHttp_t_http2sortprioritynodesiblingsdotT_http2sortPriorityNodeSiblings));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11059"
        {
            var _i = (((_tmp : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>).length) - (1 : go.GoInt) : go.GoInt);
            while ((_i >= (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11060"
                ((_tmp : go.Slice<go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>>))[(_i : go.GoInt)]._setParent(_n);
                _i--;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11062"
        {
            var _k = (@:checkr _n ?? throw "null pointer dereference")._kids;
            while (({
                final value = _k;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11063"
                if (_k._walkReadyInOrder(_openParent, _tmp, _f)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11064"
                    return true;
                };
                _k = (@:checkr _k ?? throw "null pointer dereference")._next;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11067"
        return false;
    }
    @:keep
    @:tdfield
    static public function _addBytes( _n:go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>, _b:go.GoInt64):Void {
        @:recv var _n:go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode> = _n;
        (@:checkr _n ?? throw "null pointer dereference")._bytes = ((@:checkr _n ?? throw "null pointer dereference")._bytes + (_b) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11006"
        while (({
            final value = _n;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            (@:checkr _n ?? throw "null pointer dereference")._subtreeBytes = ((@:checkr _n ?? throw "null pointer dereference")._subtreeBytes + (_b) : go.GoInt64);
            _n = (@:checkr _n ?? throw "null pointer dereference")._parent;
        };
    }
    @:keep
    @:tdfield
    static public function _setParent( _n:go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>, _parent:go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode>):Void {
        @:recv var _n:go.Ref<go._internal.net.http.Http_t_http2prioritynode.T_http2priorityNode> = _n;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10970"
        if (_n == (_parent)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10971"
            throw new go.AnyInterface(("setParent to self" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10973"
        if ((@:checkr _n ?? throw "null pointer dereference")._parent == (_parent)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10974"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10977"
        {
            var _parent = (@:checkr _n ?? throw "null pointer dereference")._parent;
            if (({
                final value = _parent;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10978"
                if (({
                    final value = (@:checkr _n ?? throw "null pointer dereference")._prev;
                    (value == null || (value : Dynamic).__nil__);
                })) {
                    (@:checkr _parent ?? throw "null pointer dereference")._kids = (@:checkr _n ?? throw "null pointer dereference")._next;
                } else {
                    (@:checkr (@:checkr _n ?? throw "null pointer dereference")._prev ?? throw "null pointer dereference")._next = (@:checkr _n ?? throw "null pointer dereference")._next;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10983"
                if (({
                    final value = (@:checkr _n ?? throw "null pointer dereference")._next;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                })) {
                    (@:checkr (@:checkr _n ?? throw "null pointer dereference")._next ?? throw "null pointer dereference")._prev = (@:checkr _n ?? throw "null pointer dereference")._prev;
                };
            };
        };
        (@:checkr _n ?? throw "null pointer dereference")._parent = _parent;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10991"
        if (({
            final value = _parent;
            (value == null || (value : Dynamic).__nil__);
        })) {
            (@:checkr _n ?? throw "null pointer dereference")._next = null;
            (@:checkr _n ?? throw "null pointer dereference")._prev = null;
        } else {
            (@:checkr _n ?? throw "null pointer dereference")._next = (@:checkr _parent ?? throw "null pointer dereference")._kids;
            (@:checkr _n ?? throw "null pointer dereference")._prev = null;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10997"
            if (({
                final value = (@:checkr _n ?? throw "null pointer dereference")._next;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                (@:checkr (@:checkr _n ?? throw "null pointer dereference")._next ?? throw "null pointer dereference")._prev = _n;
            };
            (@:checkr _parent ?? throw "null pointer dereference")._kids = _n;
        };
    }
}
