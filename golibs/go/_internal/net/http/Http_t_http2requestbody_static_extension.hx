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
@:keep @:allow(go._internal.net.http.Http.T_http2requestBody_asInterface) class T_http2requestBody_static_extension {
    @:keep
    @:tdfield
    static public function read( _b:go.Ref<go._internal.net.http.Http_t_http2requestbody.T_http2requestBody>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.net.http.Http_t_http2requestbody.T_http2requestBody> = _b;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6325"
        if ((@:checkr _b ?? throw "null pointer dereference")._needsContinue) {
            (@:checkr _b ?? throw "null pointer dereference")._needsContinue = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6327"
            (@:checkr _b ?? throw "null pointer dereference")._conn._write100ContinueHeaders((@:checkr _b ?? throw "null pointer dereference")._stream);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6329"
        if ((({
            final value = (@:checkr _b ?? throw "null pointer dereference")._pipe;
            (value == null || (value : Dynamic).__nil__);
        }) || (@:checkr _b ?? throw "null pointer dereference")._sawEOF : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6330"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.io.Io_eof.eOF };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        {
            var __tmp__ = (@:checkr _b ?? throw "null pointer dereference")._pipe.read(_p);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6333"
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
            (@:checkr _b ?? throw "null pointer dereference")._sawEOF = true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6336"
        if ((({
            final value = (@:checkr _b ?? throw "null pointer dereference")._conn;
            (value == null || (value : Dynamic).__nil__);
        }) && go._internal.net.http.Http__http2intests._http2inTests : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6337"
            return { _0 : _n, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6339"
        (@:checkr _b ?? throw "null pointer dereference")._conn._noteBodyReadFromHandler((@:checkr _b ?? throw "null pointer dereference")._stream, _n, _err);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6340"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function close( _b:go.Ref<go._internal.net.http.Http_t_http2requestbody.T_http2requestBody>):go.Error {
        @:recv var _b:go.Ref<go._internal.net.http.Http_t_http2requestbody.T_http2requestBody> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6316"
        (@:checkr _b ?? throw "null pointer dereference")._closeOnce.do_(function():Void {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6317"
            if (({
                final value = (@:checkr _b ?? throw "null pointer dereference")._pipe;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6318"
                (@:checkr _b ?? throw "null pointer dereference")._pipe.breakWithError(go._internal.net.http.Http__http2errclosedbody._http2errClosedBody);
            };
        });
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L6321"
        return (null : go.Error);
    }
}
