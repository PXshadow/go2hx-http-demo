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
@:keep @:allow(go._internal.net.http.Http.T_http2roundRobinWriteScheduler_asInterface) class T_http2roundRobinWriteScheduler_static_extension {
    @:keep
    @:tdfield
    static public function pop( _ws:go.Ref<go._internal.net.http.Http_t_http2roundrobinwritescheduler.T_http2roundRobinWriteScheduler>):{ var _0 : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest; var _1 : Bool; } {
        @:recv var _ws:go.Ref<go._internal.net.http.Http_t_http2roundrobinwritescheduler.T_http2roundRobinWriteScheduler> = _ws;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11474"
        if (!(@:checkr _ws ?? throw "null pointer dereference")._control._empty()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11475"
            return { _0 : (@:checkr _ws ?? throw "null pointer dereference")._control._shift()?.__copy__(), _1 : true };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11477"
        if (({
            final value = (@:checkr _ws ?? throw "null pointer dereference")._head;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11478"
            return { _0 : (new go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest() : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest), _1 : false };
        };
        var _q = (@:checkr _ws ?? throw "null pointer dereference")._head;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11481"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11482"
            {
                var __tmp__ = _q._consume((2147483647 : go.GoInt32)), _wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest = __tmp__._0, _ok:Bool = __tmp__._1;
                if (_ok) {
                    (@:checkr _ws ?? throw "null pointer dereference")._head = (@:checkr _q ?? throw "null pointer dereference")._next;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11484"
                    return { _0 : _wr?.__copy__(), _1 : true };
                };
            };
            _q = (@:checkr _q ?? throw "null pointer dereference")._next;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11487"
            if (_q == ((@:checkr _ws ?? throw "null pointer dereference")._head)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11488"
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11491"
        return { _0 : (new go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest() : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest), _1 : false };
    }
    @:keep
    @:tdfield
    static public function push( _ws:go.Ref<go._internal.net.http.Http_t_http2roundrobinwritescheduler.T_http2roundRobinWriteScheduler>, _wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest):Void {
        @:recv var _ws:go.Ref<go._internal.net.http.Http_t_http2roundrobinwritescheduler.T_http2roundRobinWriteScheduler> = _ws;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11454"
        if (_wr._isControl()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11455"
            (@:checkr _ws ?? throw "null pointer dereference")._control._push(_wr?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11456"
            return;
        };
        var _q = ((@:checkr _ws ?? throw "null pointer dereference")._streams[_wr.streamID()] ?? (null : go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11459"
        if (({
            final value = _q;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11463"
            if ((_wr.dataSize() > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11464"
                throw new go.AnyInterface(("add DATA on non-open stream" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11466"
            (@:checkr _ws ?? throw "null pointer dereference")._control._push(_wr?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11467"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11469"
        _q._push(_wr?.__copy__());
    }
    @:keep
    @:tdfield
    static public function adjustStream( _ws:go.Ref<go._internal.net.http.Http_t_http2roundrobinwritescheduler.T_http2roundRobinWriteScheduler>, _streamID:go.GoUInt32, _priority:go._internal.net.http.Http_t_http2priorityparam.T_http2PriorityParam):Void {
        @:recv var _ws:go.Ref<go._internal.net.http.Http_t_http2roundrobinwritescheduler.T_http2roundRobinWriteScheduler> = _ws;
    }
    @:keep
    @:tdfield
    static public function closeStream( _ws:go.Ref<go._internal.net.http.Http_t_http2roundrobinwritescheduler.T_http2roundRobinWriteScheduler>, _streamID:go.GoUInt32):Void {
        @:recv var _ws:go.Ref<go._internal.net.http.Http_t_http2roundrobinwritescheduler.T_http2roundRobinWriteScheduler> = _ws;
        var _q = ((@:checkr _ws ?? throw "null pointer dereference")._streams[_streamID] ?? (null : go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11434"
        if (({
            final value = _q;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11435"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11437"
        if ((@:checkr _q ?? throw "null pointer dereference")._next == (_q)) {
            (@:checkr _ws ?? throw "null pointer dereference")._head = null;
        } else {
            (@:checkr (@:checkr _q ?? throw "null pointer dereference")._prev ?? throw "null pointer dereference")._next = (@:checkr _q ?? throw "null pointer dereference")._next;
            (@:checkr (@:checkr _q ?? throw "null pointer dereference")._next ?? throw "null pointer dereference")._prev = (@:checkr _q ?? throw "null pointer dereference")._prev;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11443"
            if ((@:checkr _ws ?? throw "null pointer dereference")._head == (_q)) {
                (@:checkr _ws ?? throw "null pointer dereference")._head = (@:checkr _q ?? throw "null pointer dereference")._next;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11447"
        if ((@:checkr _ws ?? throw "null pointer dereference")._streams != null) (@:checkr _ws ?? throw "null pointer dereference")._streams.__remove__(_streamID);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11448"
        (@:checkr _ws ?? throw "null pointer dereference")._queuePool._put(_q);
    }
    @:keep
    @:tdfield
    static public function openStream( _ws:go.Ref<go._internal.net.http.Http_t_http2roundrobinwritescheduler.T_http2roundRobinWriteScheduler>, _streamID:go.GoUInt32, _options:go._internal.net.http.Http_t_http2openstreamoptions.T_http2OpenStreamOptions):Void {
        @:recv var _ws:go.Ref<go._internal.net.http.Http_t_http2roundrobinwritescheduler.T_http2roundRobinWriteScheduler> = _ws;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11413"
        if (({
            final value = ((@:checkr _ws ?? throw "null pointer dereference")._streams[_streamID] ?? (null : go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue>));
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11414"
            throw ({
                final __t__ = go._internal.fmt.Fmt_errorf.errorf(("stream %d already opened" : go.GoString), new go.AnyInterface(_streamID, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint32_kind))));
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            });
        };
        var _q = (@:checkr _ws ?? throw "null pointer dereference")._queuePool._get();
        (@:checkr _ws ?? throw "null pointer dereference")._streams[_streamID] = _q;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11418"
        if (({
            final value = (@:checkr _ws ?? throw "null pointer dereference")._head;
            (value == null || (value : Dynamic).__nil__);
        })) {
            (@:checkr _ws ?? throw "null pointer dereference")._head = _q;
            (@:checkr _q ?? throw "null pointer dereference")._next = _q;
            (@:checkr _q ?? throw "null pointer dereference")._prev = _q;
        } else {
            (@:checkr _q ?? throw "null pointer dereference")._prev = (@:checkr (@:checkr _ws ?? throw "null pointer dereference")._head ?? throw "null pointer dereference")._prev;
            (@:checkr _q ?? throw "null pointer dereference")._next = (@:checkr _ws ?? throw "null pointer dereference")._head;
            (@:checkr (@:checkr _q ?? throw "null pointer dereference")._prev ?? throw "null pointer dereference")._next = _q;
            (@:checkr (@:checkr _q ?? throw "null pointer dereference")._next ?? throw "null pointer dereference")._prev = _q;
        };
    }
}
