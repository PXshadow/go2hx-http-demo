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
@:keep @:allow(go._internal.net.http.Http.ResponseController_asInterface) class ResponseController_static_extension {
    @:keep
    @:tdfield
    static public function enableFullDuplex( _c:go.Ref<go._internal.net.http.Http_responsecontroller.ResponseController>):go.Error {
        @:recv var _c:go.Ref<go._internal.net.http.Http_responsecontroller.ResponseController> = _c;
        var _rw = ((@:checkr _c ?? throw "null pointer dereference")._rw : go._internal.net.http.Http_responsewriter.ResponseWriter);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/responsecontroller.go#L131"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/responsecontroller.go#L132"
            {
                final __type__ = _rw;
                if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsewriterdotresponsewriter.__type__godot_internaldotnetdothttpdotHttp_responsewriterdotResponseWriter)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.interfaceType(false, [new go._internal.internal.reflect.MethodType("enableFullDuplex", { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [_internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, { get : () -> go._internal.internal.reflect.GoType.invalidType })]))) {
                    var _t:go._internal.net.http.Http_t__interface_4.T__interface_4 = __type__ == null ? (null : go._internal.net.http.Http_t__interface_4.T__interface_4) : cast __type__;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/responsecontroller.go#L134"
                    return _t.enableFullDuplex();
                } else if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsewriterdotresponsewriter.__type__godot_internaldotnetdothttpdotHttp_responsewriterdotResponseWriter)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_rwunwrapperdott_rwunwrapper.__type__godot_internaldotnetdothttpdotHttp_t_rwunwrapperdotT_rwUnwrapper)) {
                    var _t:go._internal.net.http.Http_t_rwunwrapper.T_rwUnwrapper = __type__ == null ? (null : go._internal.net.http.Http_t_rwunwrapper.T_rwUnwrapper) : cast __type__;
                    _rw = _t.unwrap();
                } else {
                    var _t:go._internal.net.http.Http_responsewriter.ResponseWriter = __type__ == null ? (null : go._internal.net.http.Http_responsewriter.ResponseWriter) : cast __type__;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/responsecontroller.go#L138"
                    return go._internal.net.http.Http__errnotsupported._errNotSupported();
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function setWriteDeadline( _c:go.Ref<go._internal.net.http.Http_responsecontroller.ResponseController>, _deadline:go._internal.time.Time_time.Time):go.Error {
        @:recv var _c:go.Ref<go._internal.net.http.Http_responsecontroller.ResponseController> = _c;
        var _rw = ((@:checkr _c ?? throw "null pointer dereference")._rw : go._internal.net.http.Http_responsewriter.ResponseWriter);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/responsecontroller.go#L107"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/responsecontroller.go#L108"
            {
                final __type__ = _rw;
                if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsewriterdotresponsewriter.__type__godot_internaldotnetdothttpdotHttp_responsewriterdotResponseWriter)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.interfaceType(false, [new go._internal.internal.reflect.MethodType("setWriteDeadline", { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime] }, { get : () -> [_internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, { get : () -> go._internal.internal.reflect.GoType.invalidType })]))) {
                    var _t:go._internal.net.http.Http_t__interface_3.T__interface_3 = __type__ == null ? (null : go._internal.net.http.Http_t__interface_3.T__interface_3) : cast __type__;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/responsecontroller.go#L110"
                    return _t.setWriteDeadline(_deadline?.__copy__());
                } else if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsewriterdotresponsewriter.__type__godot_internaldotnetdothttpdotHttp_responsewriterdotResponseWriter)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_rwunwrapperdott_rwunwrapper.__type__godot_internaldotnetdothttpdotHttp_t_rwunwrapperdotT_rwUnwrapper)) {
                    var _t:go._internal.net.http.Http_t_rwunwrapper.T_rwUnwrapper = __type__ == null ? (null : go._internal.net.http.Http_t_rwunwrapper.T_rwUnwrapper) : cast __type__;
                    _rw = _t.unwrap();
                } else {
                    var _t:go._internal.net.http.Http_responsewriter.ResponseWriter = __type__ == null ? (null : go._internal.net.http.Http_responsewriter.ResponseWriter) : cast __type__;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/responsecontroller.go#L114"
                    return go._internal.net.http.Http__errnotsupported._errNotSupported();
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function setReadDeadline( _c:go.Ref<go._internal.net.http.Http_responsecontroller.ResponseController>, _deadline:go._internal.time.Time_time.Time):go.Error {
        @:recv var _c:go.Ref<go._internal.net.http.Http_responsecontroller.ResponseController> = _c;
        var _rw = ((@:checkr _c ?? throw "null pointer dereference")._rw : go._internal.net.http.Http_responsewriter.ResponseWriter);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/responsecontroller.go#L87"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/responsecontroller.go#L88"
            {
                final __type__ = _rw;
                if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsewriterdotresponsewriter.__type__godot_internaldotnetdothttpdotHttp_responsewriterdotResponseWriter)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.interfaceType(false, [new go._internal.internal.reflect.MethodType("setReadDeadline", { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime] }, { get : () -> [_internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, { get : () -> go._internal.internal.reflect.GoType.invalidType })]))) {
                    var _t:go._internal.net.http.Http_t__interface_2.T__interface_2 = __type__ == null ? (null : go._internal.net.http.Http_t__interface_2.T__interface_2) : cast __type__;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/responsecontroller.go#L90"
                    return _t.setReadDeadline(_deadline?.__copy__());
                } else if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsewriterdotresponsewriter.__type__godot_internaldotnetdothttpdotHttp_responsewriterdotResponseWriter)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_rwunwrapperdott_rwunwrapper.__type__godot_internaldotnetdothttpdotHttp_t_rwunwrapperdotT_rwUnwrapper)) {
                    var _t:go._internal.net.http.Http_t_rwunwrapper.T_rwUnwrapper = __type__ == null ? (null : go._internal.net.http.Http_t_rwunwrapper.T_rwUnwrapper) : cast __type__;
                    _rw = _t.unwrap();
                } else {
                    var _t:go._internal.net.http.Http_responsewriter.ResponseWriter = __type__ == null ? (null : go._internal.net.http.Http_responsewriter.ResponseWriter) : cast __type__;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/responsecontroller.go#L94"
                    return go._internal.net.http.Http__errnotsupported._errNotSupported();
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function hijack( _c:go.Ref<go._internal.net.http.Http_responsecontroller.ResponseController>):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Ref<go._internal.bufio.Bufio_readwriter.ReadWriter>; var _2 : go.Error; } {
        @:recv var _c:go.Ref<go._internal.net.http.Http_responsecontroller.ResponseController> = _c;
        var _rw = ((@:checkr _c ?? throw "null pointer dereference")._rw : go._internal.net.http.Http_responsewriter.ResponseWriter);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/responsecontroller.go#L68"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/responsecontroller.go#L69"
            {
                final __type__ = _rw;
                if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsewriterdotresponsewriter.__type__godot_internaldotnetdothttpdotHttp_responsewriterdotResponseWriter)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_hijackerdothijacker.__type__godot_internaldotnetdothttpdotHttp_hijackerdotHijacker)) {
                    var _t:go._internal.net.http.Http_hijacker.Hijacker = __type__ == null ? (null : go._internal.net.http.Http_hijacker.Hijacker) : cast __type__;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/responsecontroller.go#L71"
                    return _t.hijack();
                } else if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsewriterdotresponsewriter.__type__godot_internaldotnetdothttpdotHttp_responsewriterdotResponseWriter)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_rwunwrapperdott_rwunwrapper.__type__godot_internaldotnetdothttpdotHttp_t_rwunwrapperdotT_rwUnwrapper)) {
                    var _t:go._internal.net.http.Http_t_rwunwrapper.T_rwUnwrapper = __type__ == null ? (null : go._internal.net.http.Http_t_rwunwrapper.T_rwUnwrapper) : cast __type__;
                    _rw = _t.unwrap();
                } else {
                    var _t:go._internal.net.http.Http_responsewriter.ResponseWriter = __type__ == null ? (null : go._internal.net.http.Http_responsewriter.ResponseWriter) : cast __type__;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/responsecontroller.go#L75"
                    return { _0 : (null : go._internal.net.Net_conn.Conn), _1 : null, _2 : go._internal.net.http.Http__errnotsupported._errNotSupported() };
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function flush( _c:go.Ref<go._internal.net.http.Http_responsecontroller.ResponseController>):go.Error {
        @:recv var _c:go.Ref<go._internal.net.http.Http_responsecontroller.ResponseController> = _c;
        var _rw = ((@:checkr _c ?? throw "null pointer dereference")._rw : go._internal.net.http.Http_responsewriter.ResponseWriter);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/responsecontroller.go#L49"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/responsecontroller.go#L50"
            {
                final __type__ = _rw;
                if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsewriterdotresponsewriter.__type__godot_internaldotnetdothttpdotHttp_responsewriterdotResponseWriter)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.interfaceType(false, [new go._internal.internal.reflect.MethodType("flushError", { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [_internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, { get : () -> go._internal.internal.reflect.GoType.invalidType })]))) {
                    var _t:go._internal.net.http.Http_t__interface_1.T__interface_1 = __type__ == null ? (null : go._internal.net.http.Http_t__interface_1.T__interface_1) : cast __type__;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/responsecontroller.go#L52"
                    return _t.flushError();
                } else if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsewriterdotresponsewriter.__type__godot_internaldotnetdothttpdotHttp_responsewriterdotResponseWriter)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_flusherdotflusher.__type__godot_internaldotnetdothttpdotHttp_flusherdotFlusher)) {
                    var _t:go._internal.net.http.Http_flusher.Flusher = __type__ == null ? (null : go._internal.net.http.Http_flusher.Flusher) : cast __type__;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/responsecontroller.go#L54"
                    _t.flush();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/responsecontroller.go#L55"
                    return (null : go.Error);
                } else if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsewriterdotresponsewriter.__type__godot_internaldotnetdothttpdotHttp_responsewriterdotResponseWriter)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_rwunwrapperdott_rwunwrapper.__type__godot_internaldotnetdothttpdotHttp_t_rwunwrapperdotT_rwUnwrapper)) {
                    var _t:go._internal.net.http.Http_t_rwunwrapper.T_rwUnwrapper = __type__ == null ? (null : go._internal.net.http.Http_t_rwunwrapper.T_rwUnwrapper) : cast __type__;
                    _rw = _t.unwrap();
                } else {
                    var _t:go._internal.net.http.Http_responsewriter.ResponseWriter = __type__ == null ? (null : go._internal.net.http.Http_responsewriter.ResponseWriter) : cast __type__;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/responsecontroller.go#L59"
                    return go._internal.net.http.Http__errnotsupported._errNotSupported();
                };
            };
        };
    }
}
