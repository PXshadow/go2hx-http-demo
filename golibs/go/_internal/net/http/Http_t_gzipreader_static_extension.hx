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
@:keep @:allow(go._internal.net.http.Http.T_gzipReader_asInterface) class T_gzipReader_static_extension {
    @:keep
    @:tdfield
    static public function close( _gz:go.Ref<go._internal.net.http.Http_t_gzipreader.T_gzipReader>):go.Error {
        @:recv var _gz:go.Ref<go._internal.net.http.Http_t_gzipreader.T_gzipReader> = _gz;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2878"
        return (@:checkr _gz ?? throw "null pointer dereference")._body.close();
    }
    @:keep
    @:tdfield
    static public function read( _gz:go.Ref<go._internal.net.http.Http_t_gzipreader.T_gzipReader>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _gz:go.Ref<go._internal.net.http.Http_t_gzipreader.T_gzipReader> = _gz;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2856"
        if (({
            final value = (@:checkr _gz ?? throw "null pointer dereference")._zr;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2857"
            if ((@:checkr _gz ?? throw "null pointer dereference")._zerr == null) {
                {
                    var __tmp__ = go._internal.compress.gzip.Gzip_newreader.newReader(go.Go.asInterface((@:checkr _gz ?? throw "null pointer dereference")._body, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_bodyeofsignaldott_bodyeofsignal.__type__godot_internaldotnetdothttpdotHttp_t_bodyeofsignaldotT_bodyEOFSignal })));
                    (@:checkr _gz ?? throw "null pointer dereference")._zr = @:tmpset0 __tmp__._0;
                    (@:checkr _gz ?? throw "null pointer dereference")._zerr = @:tmpset0 __tmp__._1;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2860"
            if ((@:checkr _gz ?? throw "null pointer dereference")._zerr != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2861"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (@:checkr _gz ?? throw "null pointer dereference")._zerr };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2865"
        (@:checkr (@:checkr _gz ?? throw "null pointer dereference")._body ?? throw "null pointer dereference")._mu.lock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2866"
        if ((@:checkr (@:checkr _gz ?? throw "null pointer dereference")._body ?? throw "null pointer dereference")._closed) {
            _err = go._internal.net.http.Http__errreadonclosedresbody._errReadOnClosedResBody;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2869"
        (@:checkr (@:checkr _gz ?? throw "null pointer dereference")._body ?? throw "null pointer dereference")._mu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2871"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2872"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : _err };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L2874"
        return (@:checkr _gz ?? throw "null pointer dereference")._zr.read(_p);
    }
}
