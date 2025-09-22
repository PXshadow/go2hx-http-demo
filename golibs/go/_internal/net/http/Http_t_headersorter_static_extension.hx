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
@:keep @:allow(go._internal.net.http.Http.T_headerSorter_asInterface) class T_headerSorter_static_extension {
    @:keep
    @:tdfield
    static public function less( _s:go.Ref<go._internal.net.http.Http_t_headersorter.T_headerSorter>, _i:go.GoInt, _j:go.GoInt):Bool {
        @:recv var _s:go.Ref<go._internal.net.http.Http_t_headersorter.T_headerSorter> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L164"
        return ((@:checkr _s ?? throw "null pointer dereference")._kvs[(_i : go.GoInt)]._key < (@:checkr _s ?? throw "null pointer dereference")._kvs[(_j : go.GoInt)]._key : Bool);
    }
    @:keep
    @:tdfield
    static public function swap( _s:go.Ref<go._internal.net.http.Http_t_headersorter.T_headerSorter>, _i:go.GoInt, _j:go.GoInt):Void {
        @:recv var _s:go.Ref<go._internal.net.http.Http_t_headersorter.T_headerSorter> = _s;
        {
            final __tmp__0 = (@:checkr _s ?? throw "null pointer dereference")._kvs[(_j : go.GoInt)];
            final __tmp__1 = (@:checkr _s ?? throw "null pointer dereference")._kvs[(_i : go.GoInt)];
            final __tmp__2 = (@:checkr _s ?? throw "null pointer dereference")._kvs;
            final __tmp__3 = (_i : go.GoInt);
            final __tmp__4 = (@:checkr _s ?? throw "null pointer dereference")._kvs;
            final __tmp__5 = (_j : go.GoInt);
            __tmp__2[__tmp__3] = @:binopAssign __tmp__0;
            __tmp__4[__tmp__5] = @:binopAssign __tmp__1;
        };
    }
    @:keep
    @:tdfield
    static public function len( _s:go.Ref<go._internal.net.http.Http_t_headersorter.T_headerSorter>):go.GoInt {
        @:recv var _s:go.Ref<go._internal.net.http.Http_t_headersorter.T_headerSorter> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/header.go#L162"
        return ((@:checkr _s ?? throw "null pointer dereference")._kvs.length);
    }
}
