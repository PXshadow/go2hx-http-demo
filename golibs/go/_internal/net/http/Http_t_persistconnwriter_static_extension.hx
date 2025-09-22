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
@:keep @:allow(go._internal.net.http.Http.T_persistConnWriter_asInterface) class T_persistConnWriter_static_extension {
    @:keep
    @:tdfield
    static public function readFrom( _w:go._internal.net.http.Http_t_persistconnwriter.T_persistConnWriter, _r:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        @:recv var _w:go._internal.net.http.Http_t_persistconnwriter.T_persistConnWriter = _w?.__copy__();
        var _n = (0 : go.GoInt64), _err = (null : go.Error);
        {
            var __tmp__ = go._internal.io.Io_copy.copy((@:checkr _w._pc ?? throw "null pointer dereference")._conn, _r);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        (@:checkr _w._pc ?? throw "null pointer dereference")._nwrite = ((@:checkr _w._pc ?? throw "null pointer dereference")._nwrite + (_n) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1803"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function write( _w:go._internal.net.http.Http_t_persistconnwriter.T_persistConnWriter, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _w:go._internal.net.http.Http_t_persistconnwriter.T_persistConnWriter = _w?.__copy__();
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        {
            var __tmp__ = (@:checkr _w._pc ?? throw "null pointer dereference")._conn.write(_p);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        (@:checkr _w._pc ?? throw "null pointer dereference")._nwrite = ((@:checkr _w._pc ?? throw "null pointer dereference")._nwrite + ((_n : go.GoInt64)) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L1794"
        return { _0 : _n, _1 : _err };
    }
}
