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
@:keep @:allow(go._internal.net.http.Http.T_http2Framer_asInterface) class T_http2Framer_static_extension {
    @:keep
    @:tdfield
    static public function _readMetaFrame( _fr:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, _hf:go.Ref<go._internal.net.http.Http_t_http2headersframe.T_http2HeadersFrame>):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>; var _1 : go.Error; } {
        @:recv var _fr:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _fr;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2927"
            if ((@:checkr _fr ?? throw "null pointer dereference").allowIllegalReads) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2928"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("illegal use of AllowIllegalReads with ReadMetaHeaders" : go.GoString)) };
            };
            var _mh = (go.Go.setRef(({ _http2HeadersFrame : _hf } : go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2metaheadersframedott_http2metaheadersframe.__type__godot_internaldotnetdothttpdotHttp_t_http2metaheadersframedotT_http2MetaHeadersFrame })) : go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>);
            var _remainSize = _fr._maxHeaderListSize();
            var _sawRegular:Bool = false;
            var _invalid:go.Error = (null : go.Error);
            var _hdec = (@:checkr _fr ?? throw "null pointer dereference").readMetaHeaders;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2938"
            _hdec.setEmitEnabled(true);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2939"
            _hdec.setMaxStringLength(_fr._maxHeaderStringLen());
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2940"
            _hdec.setEmitFunc(function(_hf:_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField):Void {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2941"
                if ((go._internal.net.http.Http__http2verboselogs._http2VerboseLogs && (@:checkr _fr ?? throw "null pointer dereference")._logReads : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2942"
                    (@:checkr _fr ?? throw "null pointer dereference")._debugReadLoggerf(("http2: decoded hpack field %+v" : go.GoString), new go.AnyInterface(go.Go.asInterface(_hf, _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_headerfielddotheaderfield.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_headerfielddotHeaderField), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_headerfielddotheaderfield.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_headerfielddotHeaderField)));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2944"
                if (!_internal.golangdotorg.x.net.http.httpguts.Httpguts_validheaderfieldvalue.validHeaderFieldValue(_hf.value?.__copy__())) {
                    _invalid = go.Go.asInterface((_hf.name : go._internal.net.http.Http_t_http2headerfieldvalueerror.T_http2headerFieldValueError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2headerfieldvalueerrordott_http2headerfieldvalueerror.__type__godot_internaldotnetdothttpdotHttp_t_http2headerfieldvalueerrordotT_http2headerFieldValueError);
                };
                var _isPseudo = (go._internal.strings.Strings_hasprefix.hasPrefix(_hf.name?.__copy__(), (":" : go.GoString)) : Bool);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2949"
                if (_isPseudo) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2950"
                    if (_sawRegular) {
                        _invalid = go._internal.net.http.Http__http2errpseudoafterregular._http2errPseudoAfterRegular;
                    };
                } else {
                    _sawRegular = true;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2955"
                    if (!go._internal.net.http.Http__http2validwireheaderfieldname._http2validWireHeaderFieldName(_hf.name?.__copy__())) {
                        _invalid = go.Go.asInterface((_hf.name : go._internal.net.http.Http_t_http2headerfieldnameerror.T_http2headerFieldNameError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2headerfieldnameerrordott_http2headerfieldnameerror.__type__godot_internaldotnetdothttpdotHttp_t_http2headerfieldnameerrordotT_http2headerFieldNameError);
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2960"
                if (_invalid != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2961"
                    _hdec.setEmitEnabled(false);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2962"
                    return;
                };
                var _size = (_hf.size() : go.GoUInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2966"
                if ((_size > _remainSize : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2967"
                    _hdec.setEmitEnabled(false);
                    (@:checkr _mh ?? throw "null pointer dereference").truncated = true;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2969"
                    return;
                };
                _remainSize = (_remainSize - (_size) : go.GoUInt32);
                (@:checkr _mh ?? throw "null pointer dereference").fields = ((@:checkr _mh ?? throw "null pointer dereference").fields.__append__(_hf?.__copy__()) : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>);
            });
            {
                var _a0 = function(_hf:_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField):Void {};
                final __f__ = _hdec.setEmitFunc;
                __deferstack__.unshift({ ran : false, f : () -> __f__(_a0) });
            };
            var _hc:go._internal.net.http.Http_t_http2headersorcontinuation.T_http2headersOrContinuation = go.Go.asInterface(_hf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2headersframedott_http2headersframe.__type__godot_internaldotnetdothttpdotHttp_t_http2headersframedotT_http2HeadersFrame }));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2979"
            while (true) {
                var _frag = _hc.headerBlockFragment();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2981"
                {
                    var __tmp__ = _hdec.write(_frag), __12:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2982"
                        {
                            final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>; var _1 : go.Error; } = { _0 : null, _1 : go.Go.asInterface(((9u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError) };
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return __ret__;
                        };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2985"
                if (_hc.headersEnded()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2986"
                    break;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2988"
                {
                    var __tmp__ = _fr.readFrame(), _f:go._internal.net.http.Http_t_http2frame.T_http2Frame = __tmp__._0, _err:go.Error = __tmp__._1;
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2989"
                        {
                            final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>; var _1 : go.Error; } = { _0 : null, _1 : _err };
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return __ret__;
                        };
                    } else {
                        _hc = go.Go.asInterface((go.Go.typeAssert(({
                            final __t__ = _f;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framedott_http2frame.__type__godot_internaldotnetdothttpdotHttp_t_http2framedotT_http2Frame)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2continuationframedott_http2continuationframe.__type__godot_internaldotnetdothttpdotHttp_t_http2continuationframedotT_http2ContinuationFrame })) : go.Ref<go._internal.net.http.Http_t_http2continuationframe.T_http2ContinuationFrame>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2continuationframedott_http2continuationframe.__type__godot_internaldotnetdothttpdotHttp_t_http2continuationframedotT_http2ContinuationFrame }));
                    };
                };
            };
            (@:checkr (@:checkr _mh ?? throw "null pointer dereference")._http2HeadersFrame ?? throw "null pointer dereference")._headerFragBuf = (null : go.Slice<go.GoUInt8>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2996"
            (@:checkr _mh ?? throw "null pointer dereference")._http2HeadersFrame._invalidate();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2998"
            {
                var _err = (_hdec.close() : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2999"
                    {
                        final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>; var _1 : go.Error; } = { _0 : null, _1 : go.Go.asInterface(((9u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError) };
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3001"
            if (_invalid != null) {
                (@:checkr _fr ?? throw "null pointer dereference")._errDetail = _invalid;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3003"
                if (go._internal.net.http.Http__http2verboselogs._http2VerboseLogs) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3004"
                    go._internal.log.Log_printf.printf(("http2: invalid header: %v" : go.GoString), ({
                        final __t__ = _invalid;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3006"
                {
                    final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>; var _1 : go.Error; } = { _0 : null, _1 : go.Go.asInterface((new go._internal.net.http.Http_t_http2streamerror.T_http2StreamError((@:checkr _mh ?? throw "null pointer dereference")._http2HeadersFrame._http2FrameHeader.streamID, (1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode), _invalid) : go._internal.net.http.Http_t_http2streamerror.T_http2StreamError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamerrordott_http2streamerror.__type__godot_internaldotnetdothttpdotHttp_t_http2streamerrordotT_http2StreamError) };
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3008"
            {
                var _err = (_mh._checkPseudos() : go.Error);
                if (_err != null) {
                    (@:checkr _fr ?? throw "null pointer dereference")._errDetail = _err;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3010"
                    if (go._internal.net.http.Http__http2verboselogs._http2VerboseLogs) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3011"
                        go._internal.log.Log_printf.printf(("http2: invalid pseudo headers: %v" : go.GoString), ({
                            final __t__ = _err;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }));
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3013"
                    {
                        final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>; var _1 : go.Error; } = { _0 : null, _1 : go.Go.asInterface((new go._internal.net.http.Http_t_http2streamerror.T_http2StreamError((@:checkr _mh ?? throw "null pointer dereference")._http2HeadersFrame._http2FrameHeader.streamID, (1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode), _err) : go._internal.net.http.Http_t_http2streamerror.T_http2StreamError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamerrordott_http2streamerror.__type__godot_internaldotnetdothttpdotHttp_t_http2streamerrordotT_http2StreamError) };
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3015"
            {
                final __ret__:{ var _0 : go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>; var _1 : go.Error; } = { _0 : _mh, _1 : (null : go.Error) };
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return __ret__;
            };
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw1 throw e;
                };
                return { _0 : (null : go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>), _1 : (null : go.Error) };
            };
        } catch(__exception__) {
            {
                var exe:Dynamic = __exception__.native;
                if ((exe is haxe.ValueException)) exe = exe.value;
                if ((exe is go.AnyInterface.AnyInterfaceData) == false) {
                    if (__exception__.message == "__return__") throw "__return__";
                    exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                };
                go.Go.recover_exception = exe;
                {
                    function f() {
                        try {
                            {
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                            };
                        } catch(__exception__2) {
                            var exe:Dynamic = __exception__2.native;
                            if ((exe is haxe.ValueException)) exe = exe.value;
                            if (!(exe is go.AnyInterface.AnyInterfaceData)) {
                                if (__exception__.message == "__return__") throw "__return__";
                                exe = new go.AnyInterface((__exception__.message : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(17)));
                            };
                            go.Go.recover_exception = exe;
                            f();
                        };
                    };
                    f();
                };
                if (go.Go.recover_exception != null) {
                    final e = go.Go.recover_exception;
                    go.Go.recover_exception = null;
                    @:throw3 throw e;
                };
                return { _0 : (null : go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>), _1 : (null : go.Error) };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _maxHeaderStringLen( _fr:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>):go.GoInt {
        @:recv var _fr:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _fr;
        var _v = (_fr._maxHeaderListSize() : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2915"
        if (((_v : go.GoInt) : go.GoUInt32) == (_v)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2916"
            return (_v : go.GoInt);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2920"
        return (0 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function writeRawFrame( _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, _t:go._internal.net.http.Http_t_http2frametype.T_http2FrameType, _flags:go._internal.net.http.Http_t_http2flags.T_http2Flags, _streamID:go.GoUInt32, _payload:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2791"
        _f._startWrite(_t, _flags, _streamID);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2792"
        _f._writeBytes(_payload);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2793"
        return _f._endWrite();
    }
    @:keep
    @:tdfield
    static public function writePushPromise( _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, _p:go._internal.net.http.Http_t_http2pushpromiseparam.T_http2PushPromiseParam):go.Error {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2765"
        if ((!go._internal.net.http.Http__http2validstreamid._http2validStreamID(_p.streamID) && !(@:checkr _f ?? throw "null pointer dereference").allowIllegalWrites : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2766"
            return go._internal.net.http.Http__http2errstreamid._http2errStreamID;
        };
        var _flags:go._internal.net.http.Http_t_http2flags.T_http2Flags = ((0 : go.GoUInt8) : go._internal.net.http.Http_t_http2flags.T_http2Flags);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2769"
        if (_p.padLength != ((0 : go.GoUInt8))) {
            _flags = (_flags | ((8 : go._internal.net.http.Http_t_http2flags.T_http2Flags)) : go._internal.net.http.Http_t_http2flags.T_http2Flags);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2772"
        if (_p.endHeaders) {
            _flags = (_flags | ((4 : go._internal.net.http.Http_t_http2flags.T_http2Flags)) : go._internal.net.http.Http_t_http2flags.T_http2Flags);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2775"
        _f._startWrite((5 : go._internal.net.http.Http_t_http2frametype.T_http2FrameType), _flags, _p.streamID);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2776"
        if (_p.padLength != ((0 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2777"
            _f._writeByte(_p.padLength);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2779"
        if ((!go._internal.net.http.Http__http2validstreamid._http2validStreamID(_p.promiseID) && !(@:checkr _f ?? throw "null pointer dereference").allowIllegalWrites : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2780"
            return go._internal.net.http.Http__http2errstreamid._http2errStreamID;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2782"
        _f._writeUint32(_p.promiseID);
        (@:checkr _f ?? throw "null pointer dereference")._wbuf = ((@:checkr _f ?? throw "null pointer dereference")._wbuf.__append__(...(_p.blockFragment : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        (@:checkr _f ?? throw "null pointer dereference")._wbuf = ((@:checkr _f ?? throw "null pointer dereference")._wbuf.__append__(...((go._internal.net.http.Http__http2padzeros._http2padZeros.__slice__(0, _p.padLength) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2785"
        return _f._endWrite();
    }
    @:keep
    @:tdfield
    static public function writeContinuation( _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, _streamID:go.GoUInt32, _endHeaders:Bool, _headerBlockFragment:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2666"
        if ((!go._internal.net.http.Http__http2validstreamid._http2validStreamID(_streamID) && !(@:checkr _f ?? throw "null pointer dereference").allowIllegalWrites : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2667"
            return go._internal.net.http.Http__http2errstreamid._http2errStreamID;
        };
        var _flags:go._internal.net.http.Http_t_http2flags.T_http2Flags = ((0 : go.GoUInt8) : go._internal.net.http.Http_t_http2flags.T_http2Flags);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2670"
        if (_endHeaders) {
            _flags = (_flags | ((4 : go._internal.net.http.Http_t_http2flags.T_http2Flags)) : go._internal.net.http.Http_t_http2flags.T_http2Flags);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2673"
        _f._startWrite((9 : go._internal.net.http.Http_t_http2frametype.T_http2FrameType), _flags, _streamID);
        (@:checkr _f ?? throw "null pointer dereference")._wbuf = ((@:checkr _f ?? throw "null pointer dereference")._wbuf.__append__(...(_headerBlockFragment : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2675"
        return _f._endWrite();
    }
    @:keep
    @:tdfield
    static public function writeRSTStream( _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, _streamID:go.GoUInt32, _code:go._internal.net.http.Http_t_http2errcode.T_http2ErrCode):go.Error {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2629"
        if ((!go._internal.net.http.Http__http2validstreamid._http2validStreamID(_streamID) && !(@:checkr _f ?? throw "null pointer dereference").allowIllegalWrites : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2630"
            return go._internal.net.http.Http__http2errstreamid._http2errStreamID;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2632"
        _f._startWrite((3 : go._internal.net.http.Http_t_http2frametype.T_http2FrameType), (0 : go._internal.net.http.Http_t_http2flags.T_http2Flags), _streamID);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2633"
        _f._writeUint32((_code : go.GoUInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2634"
        return _f._endWrite();
    }
    @:keep
    @:tdfield
    static public function writePriority( _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, _streamID:go.GoUInt32, _p:go._internal.net.http.Http_t_http2priorityparam.T_http2PriorityParam):go.Error {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2589"
        if ((!go._internal.net.http.Http__http2validstreamid._http2validStreamID(_streamID) && !(@:checkr _f ?? throw "null pointer dereference").allowIllegalWrites : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2590"
            return go._internal.net.http.Http__http2errstreamid._http2errStreamID;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2592"
        if (!go._internal.net.http.Http__http2validstreamidorzero._http2validStreamIDOrZero(_p.streamDep)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2593"
            return go._internal.net.http.Http__http2errdepstreamid._http2errDepStreamID;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2595"
        _f._startWrite((2 : go._internal.net.http.Http_t_http2frametype.T_http2FrameType), (0 : go._internal.net.http.Http_t_http2flags.T_http2Flags), _streamID);
        var _v = (_p.streamDep : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2597"
        if (_p.exclusive) {
            _v = (_v | ((-2147483648u32 : go.GoUInt32)) : go.GoUInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2600"
        _f._writeUint32(_v);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2601"
        _f._writeByte(_p.weight);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2602"
        return _f._endWrite();
    }
    @:keep
    @:tdfield
    static public function writeHeaders( _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, _p:go._internal.net.http.Http_t_http2headersframeparam.T_http2HeadersFrameParam):go.Error {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2499"
        if ((!go._internal.net.http.Http__http2validstreamid._http2validStreamID(_p.streamID) && !(@:checkr _f ?? throw "null pointer dereference").allowIllegalWrites : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2500"
            return go._internal.net.http.Http__http2errstreamid._http2errStreamID;
        };
        var _flags:go._internal.net.http.Http_t_http2flags.T_http2Flags = ((0 : go.GoUInt8) : go._internal.net.http.Http_t_http2flags.T_http2Flags);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2503"
        if (_p.padLength != ((0 : go.GoUInt8))) {
            _flags = (_flags | ((8 : go._internal.net.http.Http_t_http2flags.T_http2Flags)) : go._internal.net.http.Http_t_http2flags.T_http2Flags);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2506"
        if (_p.endStream) {
            _flags = (_flags | ((1 : go._internal.net.http.Http_t_http2flags.T_http2Flags)) : go._internal.net.http.Http_t_http2flags.T_http2Flags);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2509"
        if (_p.endHeaders) {
            _flags = (_flags | ((4 : go._internal.net.http.Http_t_http2flags.T_http2Flags)) : go._internal.net.http.Http_t_http2flags.T_http2Flags);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2512"
        if (!_p.priority.isZero()) {
            _flags = (_flags | ((32 : go._internal.net.http.Http_t_http2flags.T_http2Flags)) : go._internal.net.http.Http_t_http2flags.T_http2Flags);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2515"
        _f._startWrite((1 : go._internal.net.http.Http_t_http2frametype.T_http2FrameType), _flags, _p.streamID);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2516"
        if (_p.padLength != ((0 : go.GoUInt8))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2517"
            _f._writeByte(_p.padLength);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2519"
        if (!_p.priority.isZero()) {
            var _v = (_p.priority.streamDep : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2521"
            if ((!go._internal.net.http.Http__http2validstreamidorzero._http2validStreamIDOrZero(_v) && !(@:checkr _f ?? throw "null pointer dereference").allowIllegalWrites : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2522"
                return go._internal.net.http.Http__http2errdepstreamid._http2errDepStreamID;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2524"
            if (_p.priority.exclusive) {
                _v = (_v | ((-2147483648u32 : go.GoUInt32)) : go.GoUInt32);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2527"
            _f._writeUint32(_v);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2528"
            _f._writeByte(_p.priority.weight);
        };
        (@:checkr _f ?? throw "null pointer dereference")._wbuf = ((@:checkr _f ?? throw "null pointer dereference")._wbuf.__append__(...(_p.blockFragment : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        (@:checkr _f ?? throw "null pointer dereference")._wbuf = ((@:checkr _f ?? throw "null pointer dereference")._wbuf.__append__(...((go._internal.net.http.Http__http2padzeros._http2padZeros.__slice__(0, _p.padLength) : go.Slice<go.GoUInt8>) : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2532"
        return _f._endWrite();
    }
    @:keep
    @:tdfield
    static public function writeWindowUpdate( _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, _streamID:go.GoUInt32, _incr:go.GoUInt32):go.Error {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2385"
        if (((((_incr < (1u32 : go.GoUInt32) : Bool) || (_incr > (2147483647u32 : go.GoUInt32) : Bool) : Bool)) && !(@:checkr _f ?? throw "null pointer dereference").allowIllegalWrites : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2386"
            return go._internal.errors.Errors_new_.new_(("illegal window increment value" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2388"
        _f._startWrite((8 : go._internal.net.http.Http_t_http2frametype.T_http2FrameType), (0 : go._internal.net.http.Http_t_http2flags.T_http2Flags), _streamID);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2389"
        _f._writeUint32(_incr);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2390"
        return _f._endWrite();
    }
    @:keep
    @:tdfield
    static public function writeGoAway( _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, _maxStreamID:go.GoUInt32, _code:go._internal.net.http.Http_t_http2errcode.T_http2ErrCode, _debugData:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2318"
        _f._startWrite((7 : go._internal.net.http.Http_t_http2frametype.T_http2FrameType), (0 : go._internal.net.http.Http_t_http2flags.T_http2Flags), (0u32 : go.GoUInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2319"
        _f._writeUint32((_maxStreamID & (2147483647u32 : go.GoUInt32) : go.GoUInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2320"
        _f._writeUint32((_code : go.GoUInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2321"
        _f._writeBytes(_debugData);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2322"
        return _f._endWrite();
    }
    @:keep
    @:tdfield
    static public function writePing( _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, _ack:Bool, _data:go.GoArray<go.GoUInt8>):go.Error {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _f;
        var _flags:go._internal.net.http.Http_t_http2flags.T_http2Flags = ((0 : go.GoUInt8) : go._internal.net.http.Http_t_http2flags.T_http2Flags);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2274"
        if (_ack) {
            _flags = (1 : go._internal.net.http.Http_t_http2flags.T_http2Flags);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2277"
        _f._startWrite((6 : go._internal.net.http.Http_t_http2frametype.T_http2FrameType), _flags, (0u32 : go.GoUInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2278"
        _f._writeBytes((_data.__slice__(0) : go.Slice<go.GoUInt8>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2279"
        return _f._endWrite();
    }
    @:keep
    @:tdfield
    static public function writeSettingsAck( _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>):go.Error {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2243"
        _f._startWrite((4 : go._internal.net.http.Http_t_http2frametype.T_http2FrameType), (1 : go._internal.net.http.Http_t_http2flags.T_http2Flags), (0u32 : go.GoUInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2244"
        return _f._endWrite();
    }
    @:keep
    @:tdfield
    static public function writeSettings( _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, _settings:haxe.Rest<go._internal.net.http.Http_t_http2setting.T_http2Setting>):go.Error {
        var _settings = new go.Slice<go._internal.net.http.Http_t_http2setting.T_http2Setting>(_settings.length, 0, ..._settings);
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2230"
        _f._startWrite((4 : go._internal.net.http.Http_t_http2frametype.T_http2FrameType), (0 : go._internal.net.http.Http_t_http2flags.T_http2Flags), (0u32 : go.GoUInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2231"
        if (_settings != null) for (__12 => _s in _settings) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2232"
            _f._writeUint16((_s.iD : go.GoUInt16));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2233"
            _f._writeUint32(_s.val);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2235"
        return _f._endWrite();
    }
    @:keep
    @:tdfield
    static public function _startWriteDataPadded( _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, _streamID:go.GoUInt32, _endStream:Bool, _data:go.Slice<go.GoUInt8>, _pad:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2075"
        if ((!go._internal.net.http.Http__http2validstreamid._http2validStreamID(_streamID) && !(@:checkr _f ?? throw "null pointer dereference").allowIllegalWrites : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2076"
            return go._internal.net.http.Http__http2errstreamid._http2errStreamID;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2078"
        if (((_pad.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2079"
            if (((_pad.length) > (255 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2080"
                return go._internal.net.http.Http__http2errpadlength._http2errPadLength;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2082"
            if (!(@:checkr _f ?? throw "null pointer dereference").allowIllegalWrites) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2083"
                if (_pad != null) for (__12 => _b in _pad) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2084"
                    if (_b != ((0 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2086"
                        return go._internal.net.http.Http__http2errpadbytes._http2errPadBytes;
                    };
                };
            };
        };
        var _flags:go._internal.net.http.Http_t_http2flags.T_http2Flags = ((0 : go.GoUInt8) : go._internal.net.http.Http_t_http2flags.T_http2Flags);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2092"
        if (_endStream) {
            _flags = (_flags | ((1 : go._internal.net.http.Http_t_http2flags.T_http2Flags)) : go._internal.net.http.Http_t_http2flags.T_http2Flags);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2095"
        if (_pad != null) {
            _flags = (_flags | ((8 : go._internal.net.http.Http_t_http2flags.T_http2Flags)) : go._internal.net.http.Http_t_http2flags.T_http2Flags);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2098"
        _f._startWrite((0 : go._internal.net.http.Http_t_http2frametype.T_http2FrameType), _flags, _streamID);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2099"
        if (_pad != null) {
            (@:checkr _f ?? throw "null pointer dereference")._wbuf = ((@:checkr _f ?? throw "null pointer dereference")._wbuf.__append__((_pad.length : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        };
        (@:checkr _f ?? throw "null pointer dereference")._wbuf = ((@:checkr _f ?? throw "null pointer dereference")._wbuf.__append__(...(_data : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        (@:checkr _f ?? throw "null pointer dereference")._wbuf = ((@:checkr _f ?? throw "null pointer dereference")._wbuf.__append__(...(_pad : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2104"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function writeDataPadded( _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, _streamID:go.GoUInt32, _endStream:Bool, _data:go.Slice<go.GoUInt8>, _pad:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2066"
        {
            var _err = (_f._startWriteDataPadded(_streamID, _endStream, _data, _pad) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2067"
                return _err;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2069"
        return _f._endWrite();
    }
    @:keep
    @:tdfield
    static public function writeData( _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, _streamID:go.GoUInt32, _endStream:Bool, _data:go.Slice<go.GoUInt8>):go.Error {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L2053"
        return _f.writeDataPadded(_streamID, _endStream, _data, (null : go.Slice<go.GoUInt8>));
    }
    @:keep
    @:tdfield
    static public function _checkFrameOrder( _fr:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, _f:go._internal.net.http.Http_t_http2frame.T_http2Frame):go.Error {
        @:recv var _fr:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _fr;
        var _last = ((@:checkr _fr ?? throw "null pointer dereference")._lastFrame : go._internal.net.http.Http_t_http2frame.T_http2Frame);
        (@:checkr _fr ?? throw "null pointer dereference")._lastFrame = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1944"
        if ((@:checkr _fr ?? throw "null pointer dereference").allowIllegalReads) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1945"
            return (null : go.Error);
        };
        var _fh = (_f.header()?.__copy__() : go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1949"
        if ((@:checkr _fr ?? throw "null pointer dereference")._lastHeaderStream != ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1950"
            if (_fh.type != ((9 : go._internal.net.http.Http_t_http2frametype.T_http2FrameType))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1951"
                return _fr._connError((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode), go._internal.fmt.Fmt_sprintf.sprintf(("got %s for stream %d; expected CONTINUATION following %s for stream %d" : go.GoString), new go.AnyInterface(go.Go.asInterface(_fh.type, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2frametypedott_http2frametype.__type__godot_internaldotnetdothttpdotHttp_t_http2frametypedotT_http2FrameType), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2frametypedott_http2frametype.__type__godot_internaldotnetdothttpdotHttp_t_http2frametypedotT_http2FrameType)), new go.AnyInterface(_fh.streamID, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint32_kind))), new go.AnyInterface(go.Go.asInterface(_last.header().type, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2frametypedott_http2frametype.__type__godot_internaldotnetdothttpdotHttp_t_http2frametypedotT_http2FrameType), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2frametypedott_http2frametype.__type__godot_internaldotnetdothttpdotHttp_t_http2frametypedotT_http2FrameType)), new go.AnyInterface((@:checkr _fr ?? throw "null pointer dereference")._lastHeaderStream, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint32_kind))))?.__copy__());
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1956"
            if (_fh.streamID != ((@:checkr _fr ?? throw "null pointer dereference")._lastHeaderStream)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1957"
                return _fr._connError((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode), go._internal.fmt.Fmt_sprintf.sprintf(("got CONTINUATION for stream %d; expected stream %d" : go.GoString), new go.AnyInterface(_fh.streamID, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint32_kind))), new go.AnyInterface((@:checkr _fr ?? throw "null pointer dereference")._lastHeaderStream, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint32_kind))))?.__copy__());
            };
        } else if (_fh.type == ((9 : go._internal.net.http.Http_t_http2frametype.T_http2FrameType))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1962"
            return _fr._connError((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode), go._internal.fmt.Fmt_sprintf.sprintf(("unexpected CONTINUATION for stream %d" : go.GoString), new go.AnyInterface(_fh.streamID, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint32_kind))))?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1965"
        {
            final __value__ = _fh.type;
            if (__value__ == ((1 : go._internal.net.http.Http_t_http2frametype.T_http2FrameType)) || __value__ == ((9 : go._internal.net.http.Http_t_http2frametype.T_http2FrameType))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1967"
                if (_fh.flags.has((4 : go._internal.net.http.Http_t_http2flags.T_http2Flags))) {
                    (@:checkr _fr ?? throw "null pointer dereference")._lastHeaderStream = (0u32 : go.GoUInt32);
                } else {
                    (@:checkr _fr ?? throw "null pointer dereference")._lastHeaderStream = _fh.streamID;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1974"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _connError( _fr:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, _code:go._internal.net.http.Http_t_http2errcode.T_http2ErrCode, _reason:go.GoString):go.Error {
        @:recv var _fr:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _fr;
        (@:checkr _fr ?? throw "null pointer dereference")._errDetail = go._internal.errors.Errors_new_.new_(_reason?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1935"
        return go.Go.asInterface((_code : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError);
    }
    @:keep
    @:tdfield
    static public function readFrame( _fr:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>):{ var _0 : go._internal.net.http.Http_t_http2frame.T_http2Frame; var _1 : go.Error; } {
        @:recv var _fr:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _fr;
        (@:checkr _fr ?? throw "null pointer dereference")._errDetail = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1896"
        if ((@:checkr _fr ?? throw "null pointer dereference")._lastFrame != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1897"
            (@:checkr _fr ?? throw "null pointer dereference")._lastFrame._invalidate();
        };
        var __tmp__ = go._internal.net.http.Http__http2readframeheader._http2readFrameHeader(((@:checkr _fr ?? throw "null pointer dereference")._headerBuf.__slice__(0) : go.Slice<go.GoUInt8>), (@:checkr _fr ?? throw "null pointer dereference")._r), _fh:go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1900"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1901"
            return { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1903"
        if ((_fh.length_ > (@:checkr _fr ?? throw "null pointer dereference")._maxReadSize : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1904"
            return { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : go._internal.net.http.Http__http2errframetoolarge._http2ErrFrameTooLarge };
        };
        var _payload = (@:checkr _fr ?? throw "null pointer dereference")._getReadBuf(_fh.length_);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1907"
        {
            var __tmp__ = go._internal.io.Io_readfull.readFull((@:checkr _fr ?? throw "null pointer dereference")._r, _payload), __12:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1908"
                return { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : _err };
            };
        };
        var __tmp__ = go._internal.net.http.Http__http2typeframeparser._http2typeFrameParser(_fh.type)((@:checkr _fr ?? throw "null pointer dereference")._frameCache, _fh?.__copy__(), (@:checkr _fr ?? throw "null pointer dereference")._countError, _payload), _f:go._internal.net.http.Http_t_http2frame.T_http2Frame = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1911"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1912"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connerrordott_http2connerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connerrordotT_http2connError) : go._internal.net.http.Http_t_http2connerror.T_http2connError), _1 : true };
                } catch(__exception__) {
                    { _0 : ({} : go._internal.net.http.Http_t_http2connerror.T_http2connError), _1 : false };
                }, _ce = __tmp__._0, _ok = __tmp__._1;
                if (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1913"
                    return { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : _fr._connError(_ce.code, _ce.reason?.__copy__()) };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1915"
            return { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1917"
        {
            var _err = (_fr._checkFrameOrder(_f) : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1918"
                return { _0 : (null : go._internal.net.http.Http_t_http2frame.T_http2Frame), _1 : _err };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1920"
        if ((@:checkr _fr ?? throw "null pointer dereference")._logReads) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1921"
            (@:checkr _fr ?? throw "null pointer dereference")._debugReadLoggerf(("http2: Framer %p: read %v" : go.GoString), new go.AnyInterface(go.Go.asInterface(_fr, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framerdott_http2framer.__type__godot_internaldotnetdothttpdotHttp_t_http2framerdotT_http2Framer), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framerdott_http2framer.__type__godot_internaldotnetdothttpdotHttp_t_http2framerdotT_http2Framer }))), new go.AnyInterface(go._internal.net.http.Http__http2summarizeframe._http2summarizeFrame(_f), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1923"
        if (((_fh.type == (1 : go._internal.net.http.Http_t_http2frametype.T_http2FrameType)) && ({
            final value = (@:checkr _fr ?? throw "null pointer dereference").readMetaHeaders;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1924"
            return ({
                @:explicitConversion final __tmp__ = _fr._readMetaFrame((go.Go.typeAssert(({
                    final __t__ = _f;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framedott_http2frame.__type__godot_internaldotnetdothttpdotHttp_t_http2framedotT_http2Frame)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2headersframedott_http2headersframe.__type__godot_internaldotnetdothttpdotHttp_t_http2headersframedotT_http2HeadersFrame })) : go.Ref<go._internal.net.http.Http_t_http2headersframe.T_http2HeadersFrame>));
                { _0 : go.Go.asInterface(__tmp__._0, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2metaheadersframedott_http2metaheadersframe.__type__godot_internaldotnetdothttpdotHttp_t_http2metaheadersframedotT_http2MetaHeadersFrame })), _1 : __tmp__._1 };
            });
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1926"
        return { _0 : _f, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function errorDetail( _fr:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>):go.Error {
        @:recv var _fr:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _fr;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1871"
        return (@:checkr _fr ?? throw "null pointer dereference")._errDetail;
    }
    @:keep
    @:tdfield
    static public function setMaxReadFrameSize( _fr:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, _v:go.GoUInt32):Void {
        @:recv var _fr:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _fr;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1857"
        if ((_v > (16777215u32 : go.GoUInt32) : Bool)) {
            _v = (16777215u32 : go.GoUInt32);
        };
        (@:checkr _fr ?? throw "null pointer dereference")._maxReadSize = _v;
    }
    @:keep
    @:tdfield
    static public function setReuseFrames( _fr:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>):Void {
        @:recv var _fr:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _fr;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1813"
        if (({
            final value = (@:checkr _fr ?? throw "null pointer dereference")._frameCache;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1814"
            return;
        };
        (@:checkr _fr ?? throw "null pointer dereference")._frameCache = (go.Go.setRef((new go._internal.net.http.Http_t_http2framecache.T_http2frameCache() : go._internal.net.http.Http_t_http2framecache.T_http2frameCache), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framecachedott_http2framecache.__type__godot_internaldotnetdothttpdotHttp_t_http2framecachedotT_http2frameCache })) : go.Ref<go._internal.net.http.Http_t_http2framecache.T_http2frameCache>);
    }
    @:keep
    @:tdfield
    static public function _writeUint32( _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, _v:go.GoUInt32):Void {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _f;
        (@:checkr _f ?? throw "null pointer dereference")._wbuf = ((@:checkr _f ?? throw "null pointer dereference")._wbuf.__append__(((_v >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), ((_v >> (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), ((_v >> (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), (_v : go.GoUInt8)) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function _writeUint16( _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, _v:go.GoUInt16):Void {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _f;
        (@:checkr _f ?? throw "null pointer dereference")._wbuf = ((@:checkr _f ?? throw "null pointer dereference")._wbuf.__append__(((_v >> (8i64 : go.GoUInt64) : go.GoUInt16) : go.GoUInt8), (_v : go.GoUInt8)) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function _writeBytes( _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, _v:go.Slice<go.GoUInt8>):Void {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _f;
        (@:checkr _f ?? throw "null pointer dereference")._wbuf = ((@:checkr _f ?? throw "null pointer dereference")._wbuf.__append__(...(_v : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function _writeByte( _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, _v:go.GoUInt8):Void {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _f;
        (@:checkr _f ?? throw "null pointer dereference")._wbuf = ((@:checkr _f ?? throw "null pointer dereference")._wbuf.__append__(_v) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function _logWrite( _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>):Void {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _f;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1777"
        if (({
            final value = (@:checkr _f ?? throw "null pointer dereference")._debugFramer;
            (value == null || (value : Dynamic).__nil__);
        })) {
            (@:checkr _f ?? throw "null pointer dereference")._debugFramerBuf = (go.Go.setRef(({} : go._internal.bytes.Bytes_buffer.Buffer), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>);
            (@:checkr _f ?? throw "null pointer dereference")._debugFramer = go._internal.net.http.Http__http2newframer._http2NewFramer((null : go._internal.io.Io_writer.Writer), go.Go.asInterface((@:checkr _f ?? throw "null pointer dereference")._debugFramerBuf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })));
            (@:checkr (@:checkr _f ?? throw "null pointer dereference")._debugFramer ?? throw "null pointer dereference")._logReads = false;
            (@:checkr (@:checkr _f ?? throw "null pointer dereference")._debugFramer ?? throw "null pointer dereference").allowIllegalReads = true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1785"
        (@:checkr _f ?? throw "null pointer dereference")._debugFramerBuf.write((@:checkr _f ?? throw "null pointer dereference")._wbuf);
        var __tmp__ = (@:checkr _f ?? throw "null pointer dereference")._debugFramer.readFrame(), _fr:go._internal.net.http.Http_t_http2frame.T_http2Frame = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1787"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1788"
            (@:checkr _f ?? throw "null pointer dereference")._debugWriteLoggerf(("http2: Framer %p: failed to decode just-written frame" : go.GoString), new go.AnyInterface(go.Go.asInterface(_f, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framerdott_http2framer.__type__godot_internaldotnetdothttpdotHttp_t_http2framerdotT_http2Framer), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framerdott_http2framer.__type__godot_internaldotnetdothttpdotHttp_t_http2framerdotT_http2Framer }))));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1789"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1791"
        (@:checkr _f ?? throw "null pointer dereference")._debugWriteLoggerf(("http2: Framer %p: wrote %v" : go.GoString), new go.AnyInterface(go.Go.asInterface(_f, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framerdott_http2framer.__type__godot_internaldotnetdothttpdotHttp_t_http2framerdotT_http2Framer), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framerdott_http2framer.__type__godot_internaldotnetdothttpdotHttp_t_http2framerdotT_http2Framer }))), new go.AnyInterface(go._internal.net.http.Http__http2summarizeframe._http2summarizeFrame(_fr), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
    }
    @:keep
    @:tdfield
    static public function _endWrite( _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>):go.Error {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _f;
        var _length = (((@:checkr _f ?? throw "null pointer dereference")._wbuf.length) - (9 : go.GoInt) : go.GoInt);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1758"
        if ((_length >= (16777216 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1759"
            return go._internal.net.http.Http__http2errframetoolarge._http2ErrFrameTooLarge;
        };
        (((@:checkr _f ?? throw "null pointer dereference")._wbuf.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>).__append__(((_length >> (16i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8), ((_length >> (8i64 : go.GoUInt64) : go.GoInt) : go.GoUInt8), (_length : go.GoUInt8)) : go.Slice<go.GoUInt8>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1765"
        if ((@:checkr _f ?? throw "null pointer dereference")._logWrites) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1766"
            _f._logWrite();
        };
        var __tmp__ = (@:checkr _f ?? throw "null pointer dereference")._w.write((@:checkr _f ?? throw "null pointer dereference")._wbuf), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1770"
        if (((_err == null) && (_n != ((@:checkr _f ?? throw "null pointer dereference")._wbuf.length)) : Bool)) {
            _err = go._internal.io.Io_errshortwrite.errShortWrite;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1773"
        return _err;
    }
    @:keep
    @:tdfield
    static public function _startWrite( _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, _ftype:go._internal.net.http.Http_t_http2frametype.T_http2FrameType, _flags:go._internal.net.http.Http_t_http2flags.T_http2Flags, _streamID:go.GoUInt32):Void {
        @:recv var _f:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _f;
        (@:checkr _f ?? throw "null pointer dereference")._wbuf = (((@:checkr _f ?? throw "null pointer dereference")._wbuf.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>).__append__((0 : go.GoUInt8), (0 : go.GoUInt8), (0 : go.GoUInt8), (_ftype : go.GoUInt8), (_flags : go.GoUInt8), ((_streamID >> (24i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), ((_streamID >> (16i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), ((_streamID >> (8i64 : go.GoUInt64) : go.GoUInt32) : go.GoUInt8), (_streamID : go.GoUInt8)) : go.Slice<go.GoUInt8>);
    }
    @:keep
    @:tdfield
    static public function _maxHeaderListSize( _fr:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>):go.GoUInt32 {
        @:recv var _fr:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = _fr;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1734"
        if ((@:checkr _fr ?? throw "null pointer dereference").maxHeaderListSize == ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1735"
            return (16777216u32 : go.GoUInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L1737"
        return (@:checkr _fr ?? throw "null pointer dereference").maxHeaderListSize;
    }
}
