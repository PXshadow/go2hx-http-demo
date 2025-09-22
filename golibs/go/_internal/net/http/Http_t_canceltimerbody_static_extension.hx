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
@:keep @:allow(go._internal.net.http.Http.T_cancelTimerBody_asInterface) class T_cancelTimerBody_static_extension {
    @:keep
    @:tdfield
    static public function close( _b:go.Ref<go._internal.net.http.Http_t_canceltimerbody.T_cancelTimerBody>):go.Error {
        @:recv var _b:go.Ref<go._internal.net.http.Http_t_canceltimerbody.T_cancelTimerBody> = _b;
        var _err = ((@:checkr _b ?? throw "null pointer dereference")._rc.close() : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L981"
        (@:checkr _b ?? throw "null pointer dereference")._stop();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L982"
        return _err;
    }
    @:keep
    @:tdfield
    static public function read( _b:go.Ref<go._internal.net.http.Http_t_canceltimerbody.T_cancelTimerBody>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.net.http.Http_t_canceltimerbody.T_cancelTimerBody> = _b;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        {
            var __tmp__ = (@:checkr _b ?? throw "null pointer dereference")._rc.read(_p);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L964"
        if (_err == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L965"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (null : go.Error) };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L967"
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
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L968"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L970"
        if ((@:checkr _b ?? throw "null pointer dereference")._reqDidTimeout()) {
            _err = go.Go.asInterface((go.Go.setRef(({ _err : (_err.error() + (" (Client.Timeout or context cancellation while reading body)" : go.GoString)?.__copy__() : go.GoString)?.__copy__(), _timeout : true } : go._internal.net.http.Http_t_httperror.T_httpError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_httperrordott_httperror.__type__godot_internaldotnetdothttpdotHttp_t_httperrordotT_httpError })) : go.Ref<go._internal.net.http.Http_t_httperror.T_httpError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_httperrordott_httperror.__type__godot_internaldotnetdothttpdotHttp_t_httperrordotT_httpError }));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/client.go#L976"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
}
