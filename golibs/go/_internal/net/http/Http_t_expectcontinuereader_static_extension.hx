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
@:keep @:allow(go._internal.net.http.Http.T_expectContinueReader_asInterface) class T_expectContinueReader_static_extension {
    @:keep
    @:tdfield
    static public function close( _ecr:go.Ref<go._internal.net.http.Http_t_expectcontinuereader.T_expectContinueReader>):go.Error {
        @:recv var _ecr:go.Ref<go._internal.net.http.Http_t_expectcontinuereader.T_expectContinueReader> = _ecr;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L933"
        (@:checkr _ecr ?? throw "null pointer dereference")._closed.store(true);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L934"
        return (@:checkr _ecr ?? throw "null pointer dereference")._readCloser.close();
    }
    @:keep
    @:tdfield
    static public function read( _ecr:go.Ref<go._internal.net.http.Http_t_expectcontinuereader.T_expectContinueReader>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _ecr:go.Ref<go._internal.net.http.Http_t_expectcontinuereader.T_expectContinueReader> = _ecr;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L911"
        if ((@:checkr _ecr ?? throw "null pointer dereference")._closed.load()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L912"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.net.http.Http_errbodyreadafterclose.errBodyReadAfterClose };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        var _w = (@:checkr _ecr ?? throw "null pointer dereference")._resp;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L915"
        if (((!(@:checkr _w ?? throw "null pointer dereference")._wroteContinue && (@:checkr _w ?? throw "null pointer dereference")._canWriteContinue.load() : Bool) && !(@:checkr _w ?? throw "null pointer dereference")._conn._hijacked() : Bool)) {
            (@:checkr _w ?? throw "null pointer dereference")._wroteContinue = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L917"
            (@:checkr _w ?? throw "null pointer dereference")._writeContinueMu.lock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L918"
            if ((@:checkr _w ?? throw "null pointer dereference")._canWriteContinue.load()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L919"
                (@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._bufw.writeString(("HTTP/1.1 100 Continue\r\n\r\n" : go.GoString));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L920"
                (@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._bufw.flush();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L921"
                (@:checkr _w ?? throw "null pointer dereference")._canWriteContinue.store(false);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L923"
            (@:checkr _w ?? throw "null pointer dereference")._writeContinueMu.unlock();
        };
        {
            var __tmp__ = (@:checkr _ecr ?? throw "null pointer dereference")._readCloser.read(_p);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L926"
        if (({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) == (({
            final __t__ = go._internal.io.Io_eof.eOF;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L927"
            (@:checkr _ecr ?? throw "null pointer dereference")._sawEOF.store(true);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L929"
        return { _0 : _n, _1 : _err };
    }
}
