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
@:keep @:allow(go._internal.net.http.Http.T_http2randomWriteScheduler_asInterface) class T_http2randomWriteScheduler_static_extension {
    @:keep
    @:tdfield
    static public function pop( _ws:go.Ref<go._internal.net.http.Http_t_http2randomwritescheduler.T_http2randomWriteScheduler>):{ var _0 : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest; var _1 : Bool; } {
        @:recv var _ws:go.Ref<go._internal.net.http.Http_t_http2randomwritescheduler.T_http2randomWriteScheduler> = _ws;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11369"
        if (!(@:checkr _ws ?? throw "null pointer dereference")._zero._empty()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11370"
            return { _0 : (@:checkr _ws ?? throw "null pointer dereference")._zero._shift()?.__copy__(), _1 : true };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11373"
        if ((@:checkr _ws ?? throw "null pointer dereference")._sq != null) for (_streamID => _q in (@:checkr _ws ?? throw "null pointer dereference")._sq) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11374"
            {
                var __tmp__ = _q._consume((2147483647 : go.GoInt32)), _wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest = __tmp__._0, _ok:Bool = __tmp__._1;
                if (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11375"
                    if (_q._empty()) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11376"
                        if ((@:checkr _ws ?? throw "null pointer dereference")._sq != null) (@:checkr _ws ?? throw "null pointer dereference")._sq.__remove__(_streamID);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11377"
                        (@:checkr _ws ?? throw "null pointer dereference")._queuePool._put(_q);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11379"
                    return { _0 : _wr?.__copy__(), _1 : true };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11382"
        return { _0 : (new go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest() : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest), _1 : false };
    }
    @:keep
    @:tdfield
    static public function push( _ws:go.Ref<go._internal.net.http.Http_t_http2randomwritescheduler.T_http2randomWriteScheduler>, _wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest):Void {
        @:recv var _ws:go.Ref<go._internal.net.http.Http_t_http2randomwritescheduler.T_http2randomWriteScheduler> = _ws;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11354"
        if (_wr._isControl()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11355"
            (@:checkr _ws ?? throw "null pointer dereference")._zero._push(_wr?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11356"
            return;
        };
        var _id = (_wr.streamID() : go.GoUInt32);
        var __tmp__ = ((@:checkr _ws ?? throw "null pointer dereference")._sq != null && (@:checkr _ws ?? throw "null pointer dereference")._sq.__exists__(_id) ? { _0 : (@:checkr _ws ?? throw "null pointer dereference")._sq[_id], _1 : true } : { _0 : (null : go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue>), _1 : false }), _q:go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue> = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11360"
        if (!_ok) {
            _q = (@:checkr _ws ?? throw "null pointer dereference")._queuePool._get();
            (@:checkr _ws ?? throw "null pointer dereference")._sq[_id] = _q;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11364"
        _q._push(_wr?.__copy__());
    }
    @:keep
    @:tdfield
    static public function adjustStream( _ws:go.Ref<go._internal.net.http.Http_t_http2randomwritescheduler.T_http2randomWriteScheduler>, _streamID:go.GoUInt32, _priority:go._internal.net.http.Http_t_http2priorityparam.T_http2PriorityParam):Void {
        @:recv var _ws:go.Ref<go._internal.net.http.Http_t_http2randomwritescheduler.T_http2randomWriteScheduler> = _ws;
    }
    @:keep
    @:tdfield
    static public function closeStream( _ws:go.Ref<go._internal.net.http.Http_t_http2randomwritescheduler.T_http2randomWriteScheduler>, _streamID:go.GoUInt32):Void {
        @:recv var _ws:go.Ref<go._internal.net.http.Http_t_http2randomwritescheduler.T_http2randomWriteScheduler> = _ws;
        var __tmp__ = ((@:checkr _ws ?? throw "null pointer dereference")._sq != null && (@:checkr _ws ?? throw "null pointer dereference")._sq.__exists__(_streamID) ? { _0 : (@:checkr _ws ?? throw "null pointer dereference")._sq[_streamID], _1 : true } : { _0 : (null : go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue>), _1 : false }), _q:go.Ref<go._internal.net.http.Http_t_http2writequeue.T_http2writeQueue> = __tmp__._0, _ok:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11342"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11343"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11345"
        if ((@:checkr _ws ?? throw "null pointer dereference")._sq != null) (@:checkr _ws ?? throw "null pointer dereference")._sq.__remove__(_streamID);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11346"
        (@:checkr _ws ?? throw "null pointer dereference")._queuePool._put(_q);
    }
    @:keep
    @:tdfield
    static public function openStream( _ws:go.Ref<go._internal.net.http.Http_t_http2randomwritescheduler.T_http2randomWriteScheduler>, _streamID:go.GoUInt32, _options:go._internal.net.http.Http_t_http2openstreamoptions.T_http2OpenStreamOptions):Void {
        @:recv var _ws:go.Ref<go._internal.net.http.Http_t_http2randomwritescheduler.T_http2randomWriteScheduler> = _ws;
    }
}
