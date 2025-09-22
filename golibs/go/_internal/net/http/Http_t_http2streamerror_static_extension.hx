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
@:keep @:allow(go._internal.net.http.Http.T_http2StreamError_asInterface) class T_http2StreamError_static_extension {
    @:keep
    @:tdfield
    static public function as( _e:go._internal.net.http.Http_t_http2streamerror.T_http2StreamError, _target:go.AnyInterface):Bool {
        @:recv var _e:go._internal.net.http.Http_t_http2streamerror.T_http2StreamError = _e?.__copy__();
        var _dst = (go._internal.reflect.Reflect_valueof.valueOf(_target).elem()?.__copy__() : go._internal.reflect.Reflect_value.Value);
        var _dstType = (_dst.type() : go._internal.reflect.Reflect_type_.Type_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_error.go#L17"
        if (_dstType.kind() != ((25u32 : go._internal.reflect.Reflect_kind.Kind))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_error.go#L18"
            return false;
        };
        var _src = (go._internal.reflect.Reflect_valueof.valueOf(new go.AnyInterface(go.Go.asInterface(_e, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamerrordott_http2streamerror.__type__godot_internaldotnetdothttpdotHttp_t_http2streamerrordotT_http2StreamError), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamerrordott_http2streamerror.__type__godot_internaldotnetdothttpdotHttp_t_http2streamerrordotT_http2StreamError)))?.__copy__() : go._internal.reflect.Reflect_value.Value);
        var _srcType = (_src.type() : go._internal.reflect.Reflect_type_.Type_);
        var _numField = (_srcType.numField() : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_error.go#L23"
        if (_dstType.numField() != (_numField)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_error.go#L24"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_error.go#L26"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _numField : Bool)) {
                var _sf = (_srcType.field(_i).__copy__() : go._internal.reflect.Reflect_structfield.StructField);
var _df = (_dstType.field(_i).__copy__() : go._internal.reflect.Reflect_structfield.StructField);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_error.go#L29"
                if (((_sf.name != _df.name) || !_sf.type.convertibleTo(_df.type) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_error.go#L30"
                    return false;
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_error.go#L33"
        {
            var _i = (0 : go.GoInt);
            while ((_i < _numField : Bool)) {
                var _df = (_dst.field(_i).__copy__() : go._internal.reflect.Reflect_value.Value);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_error.go#L35"
                _df.set(_src.field(_i).convert(_df.type()).__copy__());
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_error.go#L37"
        return true;
    }
    @:keep
    @:tdfield
    static public function _staysWithinBuffer( _se:go._internal.net.http.Http_t_http2streamerror.T_http2StreamError, _max:go.GoInt):Bool {
        @:recv var _se:go._internal.net.http.Http_t_http2streamerror.T_http2StreamError = _se?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10385"
        return ((13 : go.GoInt) <= _max : Bool);
    }
    @:keep
    @:tdfield
    static public function _writeFrame( _se:go._internal.net.http.Http_t_http2streamerror.T_http2StreamError, _ctx:go._internal.net.http.Http_t_http2writecontext.T_http2writeContext):go.Error {
        @:recv var _se:go._internal.net.http.Http_t_http2streamerror.T_http2StreamError = _se?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10382"
        return _ctx.framer().writeRSTStream(_se.streamID, _se.code);
    }
    @:keep
    @:tdfield
    static public function error( _e:go._internal.net.http.Http_t_http2streamerror.T_http2StreamError):go.GoString {
        @:recv var _e:go._internal.net.http.Http_t_http2streamerror.T_http2StreamError = _e?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1246"
        if (_e.cause != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1247"
            return go._internal.fmt.Fmt_sprintf.sprintf(("stream error: stream ID %d; %v; %v" : go.GoString), new go.AnyInterface(_e.streamID, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint32_kind))), new go.AnyInterface(go.Go.asInterface(_e.code, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2errcodedott_http2errcode.__type__godot_internaldotnetdothttpdotHttp_t_http2errcodedotT_http2ErrCode), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2errcodedott_http2errcode.__type__godot_internaldotnetdothttpdotHttp_t_http2errcodedotT_http2ErrCode)), ({
                final __t__ = _e.cause;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }))?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1249"
        return go._internal.fmt.Fmt_sprintf.sprintf(("stream error: stream ID %d; %v" : go.GoString), new go.AnyInterface(_e.streamID, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint32_kind))), new go.AnyInterface(go.Go.asInterface(_e.code, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2errcodedott_http2errcode.__type__godot_internaldotnetdothttpdotHttp_t_http2errcodedotT_http2ErrCode), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2errcodedott_http2errcode.__type__godot_internaldotnetdothttpdotHttp_t_http2errcodedotT_http2ErrCode)))?.__copy__();
    }
}
