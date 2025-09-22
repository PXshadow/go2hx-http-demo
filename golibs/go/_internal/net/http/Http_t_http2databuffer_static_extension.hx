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
@:keep @:allow(go._internal.net.http.Http.T_http2dataBuffer_asInterface) class T_http2dataBuffer_static_extension {
    @:keep
    @:tdfield
    static public function _lastChunkOrAlloc( _b:go.Ref<go._internal.net.http.Http_t_http2databuffer.T_http2dataBuffer>, _want:go.GoInt64):go.Slice<go.GoUInt8> {
        @:recv var _b:go.Ref<go._internal.net.http.Http_t_http2databuffer.T_http2dataBuffer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1157"
        if (((@:checkr _b ?? throw "null pointer dereference")._chunks.length) != ((0 : go.GoInt))) {
            var _last = (@:checkr _b ?? throw "null pointer dereference")._chunks[(((@:checkr _b ?? throw "null pointer dereference")._chunks.length) - (1 : go.GoInt) : go.GoInt)];
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1159"
            if (((@:checkr _b ?? throw "null pointer dereference")._w < (_last.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1160"
                return _last;
            };
        };
        var _chunk = go._internal.net.http.Http__http2getdatabufferchunk._http2getDataBufferChunk(_want);
        (@:checkr _b ?? throw "null pointer dereference")._chunks = ((@:checkr _b ?? throw "null pointer dereference")._chunks.__append__(_chunk) : go.Slice<go.Slice<go.GoUInt8>>);
        (@:checkr _b ?? throw "null pointer dereference")._w = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1166"
        return _chunk;
    }
    @:keep
    @:tdfield
    static public function write( _b:go.Ref<go._internal.net.http.Http_t_http2databuffer.T_http2dataBuffer>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.net.http.Http_t_http2databuffer.T_http2dataBuffer> = _b;
        var _ntotal = (_p.length : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1138"
        while (((_p.length) > (0 : go.GoInt) : Bool)) {
            var _want = (_p.length : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1143"
            if (((@:checkr _b ?? throw "null pointer dereference")._expected > _want : Bool)) {
                _want = (@:checkr _b ?? throw "null pointer dereference")._expected;
            };
            var _chunk = _b._lastChunkOrAlloc(_want);
            var _n = ((_chunk.__slice__((@:checkr _b ?? throw "null pointer dereference")._w) : go.Slice<go.GoUInt8>).__copyTo__(_p) : go.GoInt);
            _p = (_p.__slice__(_n) : go.Slice<go.GoUInt8>);
            (@:checkr _b ?? throw "null pointer dereference")._w = ((@:checkr _b ?? throw "null pointer dereference")._w + (_n) : go.GoInt);
            (@:checkr _b ?? throw "null pointer dereference")._size = ((@:checkr _b ?? throw "null pointer dereference")._size + (_n) : go.GoInt);
            (@:checkr _b ?? throw "null pointer dereference")._expected = ((@:checkr _b ?? throw "null pointer dereference")._expected - ((_n : go.GoInt64)) : go.GoInt64);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1153"
        return { _0 : _ntotal, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function len( _b:go.Ref<go._internal.net.http.Http_t_http2databuffer.T_http2dataBuffer>):go.GoInt {
        @:recv var _b:go.Ref<go._internal.net.http.Http_t_http2databuffer.T_http2dataBuffer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1132"
        return (@:checkr _b ?? throw "null pointer dereference")._size;
    }
    @:keep
    @:tdfield
    static public function _bytesFromFirstChunk( _b:go.Ref<go._internal.net.http.Http_t_http2databuffer.T_http2dataBuffer>):go.Slice<go.GoUInt8> {
        @:recv var _b:go.Ref<go._internal.net.http.Http_t_http2databuffer.T_http2dataBuffer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1124"
        if (((@:checkr _b ?? throw "null pointer dereference")._chunks.length) == ((1 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1125"
            return ((@:checkr _b ?? throw "null pointer dereference")._chunks[(0 : go.GoInt)].__slice__((@:checkr _b ?? throw "null pointer dereference")._r, (@:checkr _b ?? throw "null pointer dereference")._w) : go.Slice<go.GoUInt8>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1127"
        return ((@:checkr _b ?? throw "null pointer dereference")._chunks[(0 : go.GoInt)].__slice__((@:checkr _b ?? throw "null pointer dereference")._r) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function read( _b:go.Ref<go._internal.net.http.Http_t_http2databuffer.T_http2dataBuffer>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.net.http.Http_t_http2databuffer.T_http2dataBuffer> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1099"
        if ((@:checkr _b ?? throw "null pointer dereference")._size == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1100"
            return { _0 : (0 : go.GoInt), _1 : go._internal.net.http.Http__http2errreadempty._http2errReadEmpty };
        };
        var _ntotal:go.GoInt = (0 : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1103"
        while ((((_p.length) > (0 : go.GoInt) : Bool) && ((@:checkr _b ?? throw "null pointer dereference")._size > (0 : go.GoInt) : Bool) : Bool)) {
            var _readFrom = _b._bytesFromFirstChunk();
            var _n = (_p.__copyTo__(_readFrom) : go.GoInt);
            _p = (_p.__slice__(_n) : go.Slice<go.GoUInt8>);
            _ntotal = (_ntotal + (_n) : go.GoInt);
            (@:checkr _b ?? throw "null pointer dereference")._r = ((@:checkr _b ?? throw "null pointer dereference")._r + (_n) : go.GoInt);
            (@:checkr _b ?? throw "null pointer dereference")._size = ((@:checkr _b ?? throw "null pointer dereference")._size - (_n) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1111"
            if ((@:checkr _b ?? throw "null pointer dereference")._r == (((@:checkr _b ?? throw "null pointer dereference")._chunks[(0 : go.GoInt)].length))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1112"
                go._internal.net.http.Http__http2putdatabufferchunk._http2putDataBufferChunk((@:checkr _b ?? throw "null pointer dereference")._chunks[(0 : go.GoInt)]);
                var _end = (((@:checkr _b ?? throw "null pointer dereference")._chunks.length) - (1 : go.GoInt) : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1114"
                ((@:checkr _b ?? throw "null pointer dereference")._chunks.__slice__(0, _end) : go.Slice<go.Slice<go.GoUInt8>>).__copyTo__(((@:checkr _b ?? throw "null pointer dereference")._chunks.__slice__((1 : go.GoInt)) : go.Slice<go.Slice<go.GoUInt8>>));
                (@:checkr _b ?? throw "null pointer dereference")._chunks[(_end : go.GoInt)] = (null : go.Slice<go.GoUInt8>);
                (@:checkr _b ?? throw "null pointer dereference")._chunks = ((@:checkr _b ?? throw "null pointer dereference")._chunks.__slice__(0, _end) : go.Slice<go.Slice<go.GoUInt8>>);
                (@:checkr _b ?? throw "null pointer dereference")._r = (0 : go.GoInt);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1120"
        return { _0 : _ntotal, _1 : (null : go.Error) };
    }
}
