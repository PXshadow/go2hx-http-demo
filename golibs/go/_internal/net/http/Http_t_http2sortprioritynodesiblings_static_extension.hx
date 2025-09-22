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
@:keep @:allow(go._internal.net.http.Http.T_http2sortPriorityNodeSiblings_asInterface) class T_http2sortPriorityNodeSiblings_static_extension {
    @:keep
    @:tdfield
    static public function less( _z:go._internal.net.http.Http_t_http2sortprioritynodesiblings.T_http2sortPriorityNodeSiblings, _i:go.GoInt, _k:go.GoInt):Bool {
        @:recv var _z:go._internal.net.http.Http_t_http2sortprioritynodesiblings.T_http2sortPriorityNodeSiblings = _z;
        var __tv0 = (((@:checkr _z[(_i : go.GoInt)] ?? throw "null pointer dereference")._weight + (1 : go.GoUInt8) : go.GoUInt8) : go.GoFloat64), __tv1 = ((@:checkr _z[(_i : go.GoInt)] ?? throw "null pointer dereference")._subtreeBytes : go.GoFloat64);
var _bi = __tv1, _wi = __tv0;
        var __tv0 = (((@:checkr _z[(_k : go.GoInt)] ?? throw "null pointer dereference")._weight + (1 : go.GoUInt8) : go.GoUInt8) : go.GoFloat64), __tv1 = ((@:checkr _z[(_k : go.GoInt)] ?? throw "null pointer dereference")._subtreeBytes : go.GoFloat64);
var _bk = __tv1, _wk = __tv0;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11081"
        if (((_bi == (0 : go.GoFloat64)) && (_bk == (0 : go.GoFloat64)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11082"
            return (_wi >= _wk : Bool);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11084"
        if (_bk == ((0 : go.GoFloat64))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11085"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11087"
        return ((_bi / _bk : go.GoFloat64) <= (_wi / _wk : go.GoFloat64) : Bool);
    }
    @:keep
    @:tdfield
    static public function swap( _z:go._internal.net.http.Http_t_http2sortprioritynodesiblings.T_http2sortPriorityNodeSiblings, _i:go.GoInt, _k:go.GoInt):Void {
        @:recv var _z:go._internal.net.http.Http_t_http2sortprioritynodesiblings.T_http2sortPriorityNodeSiblings = _z;
        {
            final __tmp__0 = _z[(_k : go.GoInt)];
            final __tmp__1 = _z[(_i : go.GoInt)];
            final __tmp__2 = _z;
            final __tmp__3 = (_i : go.GoInt);
            final __tmp__4 = _z;
            final __tmp__5 = (_k : go.GoInt);
            __tmp__2[__tmp__3] = @:binopAssign __tmp__0;
            __tmp__4[__tmp__5] = @:binopAssign __tmp__1;
        };
    }
    @:keep
    @:tdfield
    static public function len( _z:go._internal.net.http.Http_t_http2sortprioritynodesiblings.T_http2sortPriorityNodeSiblings):go.GoInt {
        @:recv var _z:go._internal.net.http.Http_t_http2sortprioritynodesiblings.T_http2sortPriorityNodeSiblings = _z;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L11072"
        return (_z.length);
    }
}
