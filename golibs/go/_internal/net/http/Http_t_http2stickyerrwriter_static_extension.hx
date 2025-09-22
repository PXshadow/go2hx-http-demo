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
@:keep @:allow(go._internal.net.http.Http.T_http2stickyErrWriter_asInterface) class T_http2stickyErrWriter_static_extension {
    @:keep
    @:tdfield
    static public function write( _sew:go._internal.net.http.Http_t_http2stickyerrwriter.T_http2stickyErrWriter, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _sew:go._internal.net.http.Http_t_http2stickyerrwriter.T_http2stickyErrWriter = _sew?.__copy__();
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7544"
        if ((_sew._err : go.Error) != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7545"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (_sew._err : go.Error) };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7547"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7548"
            if (_sew._timeout != ((0i64 : go._internal.time.Time_duration.Duration))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7549"
                _sew._conn.setWriteDeadline(go._internal.time.Time_now.now().add(_sew._timeout)?.__copy__());
            };
            var __tmp__ = _sew._conn.write((_p.__slice__(_n) : go.Slice<go.GoUInt8>)), _nn:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            _n = (_n + (_nn) : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7553"
            if ((((_n < (_p.length) : Bool) && (_nn > (0 : go.GoInt) : Bool) : Bool) && go._internal.errors.Errors_is_.is_(_err, go._internal.os.Os_errdeadlineexceeded.errDeadlineExceeded) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7555"
                continue;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7557"
            if (_sew._timeout != ((0i64 : go._internal.time.Time_duration.Duration))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7558"
                _sew._conn.setWriteDeadline((new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time));
            };
            {
                var __tmp__ = _err;
                var x = (_sew._err : go.Error);
                x.error = __tmp__.error;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7561"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
    }
}
