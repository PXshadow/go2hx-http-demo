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
@:keep @:allow(go._internal.net.http.Http.T_finishAsyncByteRead_asInterface) class T_finishAsyncByteRead_static_extension {
    @:keep
    @:tdfield
    static public function read( _fr:go._internal.net.http.Http_t_finishasyncbyteread.T_finishAsyncByteRead, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _fr:go._internal.net.http.Http_t_finishasyncbyteread.T_finishAsyncByteRead = _fr?.__copy__();
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L1063"
        if ((_p.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L1064"
            return { _0 : _n, _1 : _err };
        };
        var _rres = ((@:checkr _fr._tw ?? throw "null pointer dereference").byteReadCh.__get__()?.__copy__() : go._internal.net.http.Http_t_readresult.T_readResult);
        {
            final __tmp__0 = _rres._n;
            final __tmp__1 = _rres._err;
            _n = @:binopAssign __tmp__0;
            _err = @:binopAssign __tmp__1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L1068"
        if (_n == ((1 : go.GoInt))) {
            _p[(0 : go.GoInt)] = _rres._b;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L1071"
        if (_err == null) {
            _err = go._internal.io.Io_eof.eOF;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L1074"
        return { _0 : _n, _1 : _err };
    }
}
