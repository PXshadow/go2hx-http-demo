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
@:keep @:allow(go._internal.net.http.Http.T_wantConnQueue_asInterface) class T_wantConnQueue_static_extension {
    @:keep
    @:tdfield
    static public function _cleanFront( _q:go.Ref<go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue>):Bool {
        @:recv var _q:go.Ref<go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue> = _q;
        var _cleaned = false;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1323"
        while (true) {
            var _w = _q._peekFront();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1325"
            if ((({
                final value = _w;
                (value == null || (value : Dynamic).__nil__);
            }) || _w._waiting() : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1326"
                return _cleaned;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1328"
            _q._popFront();
            _cleaned = true;
        };
    }
    @:keep
    @:tdfield
    static public function _peekFront( _q:go.Ref<go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue>):go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn> {
        @:recv var _q:go.Ref<go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue> = _q;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1311"
        if (((@:checkr _q ?? throw "null pointer dereference")._headPos < ((@:checkr _q ?? throw "null pointer dereference")._head.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1312"
            return (@:checkr _q ?? throw "null pointer dereference")._head[((@:checkr _q ?? throw "null pointer dereference")._headPos : go.GoInt)];
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1314"
        if ((((@:checkr _q ?? throw "null pointer dereference")._tail.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1315"
            return (@:checkr _q ?? throw "null pointer dereference")._tail[(0 : go.GoInt)];
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1317"
        return null;
    }
    @:keep
    @:tdfield
    static public function _popFront( _q:go.Ref<go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue>):go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn> {
        @:recv var _q:go.Ref<go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue> = _q;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1296"
        if (((@:checkr _q ?? throw "null pointer dereference")._headPos >= ((@:checkr _q ?? throw "null pointer dereference")._head.length) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1297"
            if (((@:checkr _q ?? throw "null pointer dereference")._tail.length) == ((0 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1298"
                return null;
            };
            {
                final __tmp__0 = (@:checkr _q ?? throw "null pointer dereference")._tail;
                final __tmp__1 = (0 : go.GoInt);
                final __tmp__2 = ((@:checkr _q ?? throw "null pointer dereference")._head.__slice__(0, (0 : go.GoInt)) : go.Slice<go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn>>);
                (@:checkr _q ?? throw "null pointer dereference")._head = @:binopAssign __tmp__0;
                (@:checkr _q ?? throw "null pointer dereference")._headPos = @:binopAssign __tmp__1;
                (@:checkr _q ?? throw "null pointer dereference")._tail = @:binopAssign __tmp__2;
            };
        };
        var _w = (@:checkr _q ?? throw "null pointer dereference")._head[((@:checkr _q ?? throw "null pointer dereference")._headPos : go.GoInt)];
        (@:checkr _q ?? throw "null pointer dereference")._head[((@:checkr _q ?? throw "null pointer dereference")._headPos : go.GoInt)] = null;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1305"
        (@:checkr _q ?? throw "null pointer dereference")._headPos++;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1306"
        return _w;
    }
    @:keep
    @:tdfield
    static public function _pushBack( _q:go.Ref<go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue>, _w:go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn>):Void {
        @:recv var _q:go.Ref<go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue> = _q;
        (@:checkr _q ?? throw "null pointer dereference")._tail = ((@:checkr _q ?? throw "null pointer dereference")._tail.__append__(_w) : go.Slice<go.Ref<go._internal.net.http.Http_t_wantconn.T_wantConn>>);
    }
    @:keep
    @:tdfield
    static public function _len( _q:go.Ref<go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue>):go.GoInt {
        @:recv var _q:go.Ref<go._internal.net.http.Http_t_wantconnqueue.T_wantConnQueue> = _q;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1286"
        return ((((@:checkr _q ?? throw "null pointer dereference")._head.length) - (@:checkr _q ?? throw "null pointer dereference")._headPos : go.GoInt) + ((@:checkr _q ?? throw "null pointer dereference")._tail.length) : go.GoInt);
    }
}
