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
@:keep @:allow(go._internal.net.http.Http.T_http2sorter_asInterface) class T_http2sorter_static_extension {
    @:keep
    @:tdfield
    static public function sortStrings( _s:go.Ref<go._internal.net.http.Http_t_http2sorter.T_http2sorter>, _ss:go.Slice<go.GoString>):Void {
        @:recv var _s:go.Ref<go._internal.net.http.Http_t_http2sorter.T_http2sorter> = _s;
        var _save = (@:checkr _s ?? throw "null pointer dereference")._v;
        (@:checkr _s ?? throw "null pointer dereference")._v = _ss;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3676"
        go._internal.sort.Sort_sort.sort(go.Go.asInterface(_s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2sorterdott_http2sorter.__type__godot_internaldotnetdothttpdotHttp_t_http2sorterdotT_http2sorter })));
        (@:checkr _s ?? throw "null pointer dereference")._v = _save;
    }
    @:keep
    @:tdfield
    static public function keys( _s:go.Ref<go._internal.net.http.Http_t_http2sorter.T_http2sorter>, _h:go._internal.net.http.Http_header.Header):go.Slice<go.GoString> {
        @:recv var _s:go.Ref<go._internal.net.http.Http_t_http2sorter.T_http2sorter> = _s;
        var _keys = ((@:checkr _s ?? throw "null pointer dereference")._v.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoString>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3663"
        if (_h != null) for (_k => _ in _h) {
            _keys = (_keys.__append__(_k?.__copy__()) : go.Slice<go.GoString>);
        };
        (@:checkr _s ?? throw "null pointer dereference")._v = _keys;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3667"
        go._internal.sort.Sort_sort.sort(go.Go.asInterface(_s, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2sorterdott_http2sorter.__type__godot_internaldotnetdothttpdotHttp_t_http2sorterdotT_http2sorter })));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3668"
        return _keys;
    }
    @:keep
    @:tdfield
    static public function less( _s:go.Ref<go._internal.net.http.Http_t_http2sorter.T_http2sorter>, _i:go.GoInt, _j:go.GoInt):Bool {
        @:recv var _s:go.Ref<go._internal.net.http.Http_t_http2sorter.T_http2sorter> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3655"
        return ((@:checkr _s ?? throw "null pointer dereference")._v[(_i : go.GoInt)] < (@:checkr _s ?? throw "null pointer dereference")._v[(_j : go.GoInt)] : Bool);
    }
    @:keep
    @:tdfield
    static public function swap( _s:go.Ref<go._internal.net.http.Http_t_http2sorter.T_http2sorter>, _i:go.GoInt, _j:go.GoInt):Void {
        @:recv var _s:go.Ref<go._internal.net.http.Http_t_http2sorter.T_http2sorter> = _s;
        {
            final __tmp__0 = (@:checkr _s ?? throw "null pointer dereference")._v[(_j : go.GoInt)]?.__copy__();
            final __tmp__1 = (@:checkr _s ?? throw "null pointer dereference")._v[(_i : go.GoInt)]?.__copy__();
            final __tmp__2 = (@:checkr _s ?? throw "null pointer dereference")._v;
            final __tmp__3 = (_i : go.GoInt);
            final __tmp__4 = (@:checkr _s ?? throw "null pointer dereference")._v;
            final __tmp__5 = (_j : go.GoInt);
            __tmp__2[__tmp__3] = @:binopAssign __tmp__0;
            __tmp__4[__tmp__5] = @:binopAssign __tmp__1;
        };
    }
    @:keep
    @:tdfield
    static public function len( _s:go.Ref<go._internal.net.http.Http_t_http2sorter.T_http2sorter>):go.GoInt {
        @:recv var _s:go.Ref<go._internal.net.http.Http_t_http2sorter.T_http2sorter> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3651"
        return ((@:checkr _s ?? throw "null pointer dereference")._v.length);
    }
}
