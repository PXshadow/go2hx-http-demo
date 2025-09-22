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
@:keep @:allow(go._internal.net.http.Http.T_http2stream_asInterface) class T_http2stream_static_extension {
    @:keep
    @:tdfield
    static public function _processTrailerHeaders( _st:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>, _f:go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>):go.Error {
        @:recv var _st:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream> = _st;
        var _sc = (@:checkr _st ?? throw "null pointer dereference")._sc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5879"
        (@:checkr _sc ?? throw "null pointer dereference")._serveG._check();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5880"
        if ((@:checkr _st ?? throw "null pointer dereference")._gotTrailerHeader) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5881"
            return _sc._countError(("dup_trailers" : go.GoString), go.Go.asInterface(((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError));
        };
        (@:checkr _st ?? throw "null pointer dereference")._gotTrailerHeader = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5884"
        if (!_f.streamEnded()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5885"
            return _sc._countError(("trailers_not_ended" : go.GoString), go.Go.asInterface(go._internal.net.http.Http__http2streamerror._http2streamError((@:checkr _st ?? throw "null pointer dereference")._id, (1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode)), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamerrordott_http2streamerror.__type__godot_internaldotnetdothttpdotHttp_t_http2streamerrordotT_http2StreamError));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5888"
        if (((_f.pseudoFields().length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5889"
            return _sc._countError(("trailers_pseudo" : go.GoString), go.Go.asInterface(go._internal.net.http.Http__http2streamerror._http2streamError((@:checkr _st ?? throw "null pointer dereference")._id, (1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode)), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamerrordott_http2streamerror.__type__godot_internaldotnetdothttpdotHttp_t_http2streamerrordotT_http2StreamError));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5891"
        if ((@:checkr _st ?? throw "null pointer dereference")._trailer != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5892"
            if (_f.regularFields() != null) for (__12 => _hf in _f.regularFields()) {
                var _key = (_sc._canonicalHeader(_hf.name?.__copy__())?.__copy__() : go.GoString);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5894"
                if (!_internal.golangdotorg.x.net.http.httpguts.Httpguts_validtrailerheader.validTrailerHeader(_key?.__copy__())) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5898"
                    return _sc._countError(("trailers_bogus" : go.GoString), go.Go.asInterface(go._internal.net.http.Http__http2streamerror._http2streamError((@:checkr _st ?? throw "null pointer dereference")._id, (1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode)), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamerrordott_http2streamerror.__type__godot_internaldotnetdothttpdotHttp_t_http2streamerrordotT_http2StreamError));
                };
                (@:checkr _st ?? throw "null pointer dereference")._trailer[_key] = (((@:checkr _st ?? throw "null pointer dereference")._trailer[_key] ?? (null : go.Slice<go.GoString>)).__append__(_hf.value?.__copy__()) : go.Slice<go.GoString>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5903"
        _st._endStream();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5904"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _onWriteTimeout( _st:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>):Void {
        @:recv var _st:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream> = _st;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5733"
        (@:checkr _st ?? throw "null pointer dereference")._sc._writeFrameFromHandler(({ _write : go.Go.asInterface(({ streamID : (@:checkr _st ?? throw "null pointer dereference")._id, code : (2u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode), cause : go._internal.os.Os_errdeadlineexceeded.errDeadlineExceeded } : go._internal.net.http.Http_t_http2streamerror.T_http2StreamError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamerrordott_http2streamerror.__type__godot_internaldotnetdothttpdotHttp_t_http2streamerrordotT_http2StreamError) } : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest));
    }
    @:keep
    @:tdfield
    static public function _onReadTimeout( _st:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>):Void {
        @:recv var _st:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream> = _st;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5727"
        (@:checkr _st ?? throw "null pointer dereference")._body.closeWithError(go._internal.fmt.Fmt_errorf.errorf(("%w" : go.GoString), ({
            final __t__ = go._internal.os.Os_errdeadlineexceeded.errDeadlineExceeded;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        })));
    }
    @:keep
    @:tdfield
    static public function _copyTrailersToHandlerRequest( _st:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>):Void {
        @:recv var _st:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream> = _st;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5714"
        if ((@:checkr _st ?? throw "null pointer dereference")._trailer != null) for (_k => _vv in (@:checkr _st ?? throw "null pointer dereference")._trailer) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5715"
            {
                var __tmp__ = ((@:checkr _st ?? throw "null pointer dereference")._reqTrailer != null && (@:checkr _st ?? throw "null pointer dereference")._reqTrailer.__exists__(_k?.__copy__()) ? { _0 : (@:checkr _st ?? throw "null pointer dereference")._reqTrailer[_k?.__copy__()], _1 : true } : { _0 : (null : go.Slice<go.GoString>), _1 : false }), __12:go.Slice<go.GoString> = __tmp__._0, _ok:Bool = __tmp__._1;
                if (_ok) {
                    (@:checkr _st ?? throw "null pointer dereference")._reqTrailer[_k] = _vv;
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _endStream( _st:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>):Void {
        @:recv var _st:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream> = _st;
        var _sc = (@:checkr _st ?? throw "null pointer dereference")._sc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5699"
        (@:checkr _sc ?? throw "null pointer dereference")._serveG._check();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5701"
        if ((((@:checkr _st ?? throw "null pointer dereference")._declBodyBytes != (-1i64 : go.GoInt64)) && ((@:checkr _st ?? throw "null pointer dereference")._declBodyBytes != (@:checkr _st ?? throw "null pointer dereference")._bodyBytes) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5702"
            (@:checkr _st ?? throw "null pointer dereference")._body.closeWithError(go._internal.fmt.Fmt_errorf.errorf(("request declared a Content-Length of %d but only wrote %d bytes" : go.GoString), new go.AnyInterface((@:checkr _st ?? throw "null pointer dereference")._declBodyBytes, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int64_kind))), new go.AnyInterface((@:checkr _st ?? throw "null pointer dereference")._bodyBytes, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int64_kind)))));
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5705"
            (@:checkr _st ?? throw "null pointer dereference")._body._closeWithErrorAndCode(go._internal.io.Io_eof.eOF, _st._copyTrailersToHandlerRequest);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5706"
            (@:checkr _st ?? throw "null pointer dereference")._body.closeWithError(go._internal.io.Io_eof.eOF);
        };
        (@:checkr _st ?? throw "null pointer dereference")._state = (3 : go._internal.net.http.Http_t_http2streamstate.T_http2streamState);
    }
    @:keep
    @:tdfield
    static public function _isPushed( _st:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>):Bool {
        @:recv var _st:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream> = _st;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L5692"
        return ((@:checkr _st ?? throw "null pointer dereference")._id % (2u32 : go.GoUInt32) : go.GoUInt32) == ((0u32 : go.GoUInt32));
    }
}
