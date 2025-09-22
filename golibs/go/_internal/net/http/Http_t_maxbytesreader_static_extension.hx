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
@:keep @:allow(go._internal.net.http.Http.T_maxBytesReader_asInterface) class T_maxBytesReader_static_extension {
    @:keep
    @:tdfield
    static public function close( _l:go.Ref<go._internal.net.http.Http_t_maxbytesreader.T_maxBytesReader>):go.Error {
        @:recv var _l:go.Ref<go._internal.net.http.Http_t_maxbytesreader.T_maxBytesReader> = _l;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1208"
        return (@:checkr _l ?? throw "null pointer dereference")._r.close();
    }
    @:keep
    @:tdfield
    static public function read( _l:go.Ref<go._internal.net.http.Http_t_maxbytesreader.T_maxBytesReader>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _l:go.Ref<go._internal.net.http.Http_t_maxbytesreader.T_maxBytesReader> = _l;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1166"
        if ((@:checkr _l ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1167"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (@:checkr _l ?? throw "null pointer dereference")._err };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1169"
        if ((_p.length) == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1170"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1176"
        if ((((_p.length : go.GoInt64) - (1i64 : go.GoInt64) : go.GoInt64) > (@:checkr _l ?? throw "null pointer dereference")._n : Bool)) {
            _p = (_p.__slice__(0, ((@:checkr _l ?? throw "null pointer dereference")._n + (1i64 : go.GoInt64) : go.GoInt64)) : go.Slice<go.GoUInt8>);
        };
        {
            var __tmp__ = (@:checkr _l ?? throw "null pointer dereference")._r.read(_p);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1181"
        if (((_n : go.GoInt64) <= (@:checkr _l ?? throw "null pointer dereference")._n : Bool)) {
            (@:checkr _l ?? throw "null pointer dereference")._n = ((@:checkr _l ?? throw "null pointer dereference")._n - ((_n : go.GoInt64)) : go.GoInt64);
            (@:checkr _l ?? throw "null pointer dereference")._err = _err;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1184"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        _n = ((@:checkr _l ?? throw "null pointer dereference")._n : go.GoInt);
        (@:checkr _l ?? throw "null pointer dereference")._n = (0i64 : go.GoInt64);
        {};
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1200"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = (@:checkr _l ?? throw "null pointer dereference")._w;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsewriterdotresponsewriter.__type__godot_internaldotnetdothttpdotHttp_responsewriterdotResponseWriter)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_read___localname___requesttoolarger_39156dott_read___localname___requesttoolarger_39156.__type__godot_internaldotnetdothttpdotHttp_t_read___localname___requesttoolarger_39156dotT_read___localname___requestTooLarger_39156) : go._internal.net.http.Http_t_read___localname___requesttoolarger_39156.T_read___localname___requestTooLarger_39156), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.net.http.Http_t_read___localname___requesttoolarger_39156.T_read___localname___requestTooLarger_39156), _1 : false };
            }, _res = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1201"
                _res._requestTooLarge();
            };
        };
        (@:checkr _l ?? throw "null pointer dereference")._err = go.Go.asInterface((go.Go.setRef((new go._internal.net.http.Http_maxbyteserror.MaxBytesError((@:checkr _l ?? throw "null pointer dereference")._i) : go._internal.net.http.Http_maxbyteserror.MaxBytesError), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_maxbyteserrordotmaxbyteserror.__type__godot_internaldotnetdothttpdotHttp_maxbyteserrordotMaxBytesError })) : go.Ref<go._internal.net.http.Http_maxbyteserror.MaxBytesError>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_maxbyteserrordotmaxbyteserror.__type__godot_internaldotnetdothttpdotHttp_maxbyteserrordotMaxBytesError }));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1204"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : (@:checkr _l ?? throw "null pointer dereference")._err };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
}
