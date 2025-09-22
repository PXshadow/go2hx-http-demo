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
@:keep @:allow(go._internal.net.http.Http.T_http2clientConnReadLoop_asInterface) class T_http2clientConnReadLoop_static_extension {
    @:keep
    @:tdfield
    static public function _processPushPromise( _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop>, _f:go.Ref<go._internal.net.http.Http_t_http2pushpromiseframe.T_http2PushPromiseFrame>):go.Error {
        @:recv var _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop> = _rl;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10076"
        return go.Go.asInterface(((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError);
    }
    @:keep
    @:tdfield
    static public function _processPing( _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop>, _f:go.Ref<go._internal.net.http.Http_t_http2pingframe.T_http2PingFrame>):go.Error {
        @:recv var _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop> = _rl;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10048"
            if (_f.isAck()) {
                var _cc = (@:checkr _rl ?? throw "null pointer dereference")._cc;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10050"
                (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
                {
                    final __f__ = (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock;
                    __deferstack__.unshift({ ran : false, f : () -> __f__() });
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10053"
                {
                    var __tmp__ = ((@:checkr _cc ?? throw "null pointer dereference")._pings != null && (@:checkr _cc ?? throw "null pointer dereference")._pings.__exists__((@:checkr _f ?? throw "null pointer dereference").data?.__copy__()) ? { _0 : (@:checkr _cc ?? throw "null pointer dereference")._pings[(@:checkr _f ?? throw "null pointer dereference").data?.__copy__()], _1 : true } : { _0 : (null : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>), _1 : false }), _c:go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0> = __tmp__._0, _ok:Bool = __tmp__._1;
                    if (_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10054"
                        if (_c != null) _c.__close__();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10055"
                        if ((@:checkr _cc ?? throw "null pointer dereference")._pings != null) (@:checkr _cc ?? throw "null pointer dereference")._pings.__remove__((@:checkr _f ?? throw "null pointer dereference").data);
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10057"
                {
                    final __ret__:go.Error = (null : go.Error);
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            var _cc = (@:checkr _rl ?? throw "null pointer dereference")._cc;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10060"
            (@:checkr _cc ?? throw "null pointer dereference")._wmu.lock();
            {
                final __f__ = (@:checkr _cc ?? throw "null pointer dereference")._wmu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10062"
            {
                var _err = ((@:checkr _cc ?? throw "null pointer dereference")._fr.writePing(true, (@:checkr _f ?? throw "null pointer dereference").data?.__copy__()) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10063"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return _err;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10065"
            {
                final __ret__:go.Error = (@:checkr _cc ?? throw "null pointer dereference")._bw.flush();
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
                return (null : go.Error);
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
                return (null : go.Error);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _processResetStream( _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop>, _f:go.Ref<go._internal.net.http.Http_t_http2rststreamframe.T_http2RSTStreamFrame>):go.Error {
        @:recv var _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop> = _rl;
        var _cs = _rl._streamByID((@:checkr _f ?? throw "null pointer dereference")._http2FrameHeader.streamID);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9985"
        if (({
            final value = _cs;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9987"
            return (null : go.Error);
        };
        var _serr = (go._internal.net.http.Http__http2streamerror._http2streamError((@:checkr _cs ?? throw "null pointer dereference").iD, (@:checkr _f ?? throw "null pointer dereference").errCode)?.__copy__() : go._internal.net.http.Http_t_http2streamerror.T_http2StreamError);
        _serr.cause = go._internal.net.http.Http__http2errfrompeer._http2errFromPeer;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9991"
        if ((@:checkr _f ?? throw "null pointer dereference").errCode == ((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9992"
            (@:checkr _rl ?? throw "null pointer dereference")._cc.setDoNotReuse();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9994"
        {
            var _fn = ((@:checkr (@:checkr (@:checkr _cs ?? throw "null pointer dereference")._cc ?? throw "null pointer dereference")._t ?? throw "null pointer dereference").countError : go.GoString -> Void);
            if (_fn != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9995"
                _fn((("recv_rststream_" : go.GoString) + (@:checkr _f ?? throw "null pointer dereference").errCode._stringToken()?.__copy__() : go.GoString)?.__copy__());
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9997"
        _cs._abortStream(go.Go.asInterface(_serr, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamerrordott_http2streamerror.__type__godot_internaldotnetdothttpdotHttp_t_http2streamerrordotT_http2StreamError));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9999"
        (@:checkr _cs ?? throw "null pointer dereference")._bufPipe.closeWithError(go.Go.asInterface(_serr, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamerrordott_http2streamerror.__type__godot_internaldotnetdothttpdotHttp_t_http2streamerrordotT_http2StreamError));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10000"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _processWindowUpdate( _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop>, _f:go.Ref<go._internal.net.http.Http_t_http2windowupdateframe.T_http2WindowUpdateFrame>):go.Error {
        @:recv var _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop> = _rl;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var _cc = (@:checkr _rl ?? throw "null pointer dereference")._cc;
            var _cs = _rl._streamByID((@:checkr _f ?? throw "null pointer dereference")._http2FrameHeader.streamID);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9965"
            if ((((@:checkr _f ?? throw "null pointer dereference")._http2FrameHeader.streamID != (0u32 : go.GoUInt32)) && ({
                final value = _cs;
                (value == null || (value : Dynamic).__nil__);
            }) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9966"
                return (null : go.Error);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9969"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var _fl = (go.Go.setRef((@:checkr _cc ?? throw "null pointer dereference")._flow, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2outflowdott_http2outflow.__type__godot_internaldotnetdothttpdotHttp_t_http2outflowdotT_http2outflow })) : go.Ref<go._internal.net.http.Http_t_http2outflow.T_http2outflow>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9973"
            if (({
                final value = _cs;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                _fl = (go.Go.setRef((@:checkr _cs ?? throw "null pointer dereference")._flow, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2outflowdott_http2outflow.__type__godot_internaldotnetdothttpdotHttp_t_http2outflowdotT_http2outflow })) : go.Ref<go._internal.net.http.Http_t_http2outflow.T_http2outflow>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9976"
            if (!_fl._add(((@:checkr _f ?? throw "null pointer dereference").increment : go.GoInt32))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9977"
                {
                    final __ret__:go.Error = go.Go.asInterface(((3u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError);
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9979"
            (@:checkr _cc ?? throw "null pointer dereference")._cond.broadcast();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9980"
            {
                final __ret__:go.Error = (null : go.Error);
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
                return (null : go.Error);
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
                return (null : go.Error);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _processSettingsNoWrite( _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop>, _f:go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame>):go.Error {
        @:recv var _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop> = _rl;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var _cc = (@:checkr _rl ?? throw "null pointer dereference")._cc;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9896"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9899"
            if (_f.isAck()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9900"
                if ((@:checkr _cc ?? throw "null pointer dereference")._wantSettingsAck) {
                    (@:checkr _cc ?? throw "null pointer dereference")._wantSettingsAck = false;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9902"
                    {
                        final __ret__:go.Error = (null : go.Error);
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9904"
                {
                    final __ret__:go.Error = go.Go.asInterface(((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError);
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            var _seenMaxConcurrentStreams:Bool = false;
            var _err = (_f.foreachSetting(function(_s:go._internal.net.http.Http_t_http2setting.T_http2Setting):go.Error {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9909"
                {
                    final __value__ = _s.iD;
                    if (__value__ == ((5 : go._internal.net.http.Http_t_http2settingid.T_http2SettingID))) {
                        (@:checkr _cc ?? throw "null pointer dereference")._maxFrameSize = _s.val;
                    } else if (__value__ == ((3 : go._internal.net.http.Http_t_http2settingid.T_http2SettingID))) {
                        (@:checkr _cc ?? throw "null pointer dereference")._maxConcurrentStreams = _s.val;
                        _seenMaxConcurrentStreams = true;
                    } else if (__value__ == ((6 : go._internal.net.http.Http_t_http2settingid.T_http2SettingID))) {
                        (@:checkr _cc ?? throw "null pointer dereference")._peerMaxHeaderListSize = (_s.val : go.GoUInt64);
                    } else if (__value__ == ((4 : go._internal.net.http.Http_t_http2settingid.T_http2SettingID))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9922"
                        if ((_s.val > (2147483647u32 : go.GoUInt32) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9923"
                            return go.Go.asInterface(((3u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError);
                        };
                        var _delta = ((_s.val : go.GoInt32) - ((@:checkr _cc ?? throw "null pointer dereference")._initialWindowSize : go.GoInt32) : go.GoInt32);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9930"
                        if ((@:checkr _cc ?? throw "null pointer dereference")._streams != null) for (__12 => _cs in (@:checkr _cc ?? throw "null pointer dereference")._streams) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9931"
                            (@:checkr _cs ?? throw "null pointer dereference")._flow._add(_delta);
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9933"
                        (@:checkr _cc ?? throw "null pointer dereference")._cond.broadcast();
                        (@:checkr _cc ?? throw "null pointer dereference")._initialWindowSize = _s.val;
                    } else if (__value__ == ((1 : go._internal.net.http.Http_t_http2settingid.T_http2SettingID))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9937"
                        (@:checkr _cc ?? throw "null pointer dereference")._henc.setMaxDynamicTableSize(_s.val);
                        (@:checkr _cc ?? throw "null pointer dereference")._peerMaxHeaderTableSize = _s.val;
                    } else {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9940"
                        _cc._vlogf(("Unhandled Setting: %v" : go.GoString), new go.AnyInterface(go.Go.asInterface(_s, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2settingdott_http2setting.__type__godot_internaldotnetdothttpdotHttp_t_http2settingdotT_http2Setting), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2settingdott_http2setting.__type__godot_internaldotnetdothttpdotHttp_t_http2settingdotT_http2Setting)));
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9942"
                return (null : go.Error);
            }) : go.Error);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9944"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9945"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9948"
            if (!(@:checkr _cc ?? throw "null pointer dereference")._seenSettings) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9949"
                if (!_seenMaxConcurrentStreams) {
                    (@:checkr _cc ?? throw "null pointer dereference")._maxConcurrentStreams = (1000u32 : go.GoUInt32);
                };
                (@:checkr _cc ?? throw "null pointer dereference")._seenSettings = true;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9959"
            {
                final __ret__:go.Error = (null : go.Error);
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
                return (null : go.Error);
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
                return (null : go.Error);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _processSettings( _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop>, _f:go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame>):go.Error {
        @:recv var _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop> = _rl;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var _cc = (@:checkr _rl ?? throw "null pointer dereference")._cc;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9881"
            (@:checkr _cc ?? throw "null pointer dereference")._wmu.lock();
            {
                final __f__ = (@:checkr _cc ?? throw "null pointer dereference")._wmu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9884"
            {
                var _err = (_rl._processSettingsNoWrite(_f) : go.Error);
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9885"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return _err;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9887"
            if (!_f.isAck()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9888"
                (@:checkr _cc ?? throw "null pointer dereference")._fr.writeSettingsAck();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9889"
                (@:checkr _cc ?? throw "null pointer dereference")._bw.flush();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9891"
            {
                final __ret__:go.Error = (null : go.Error);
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
                return (null : go.Error);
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
                return (null : go.Error);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _processGoAway( _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop>, _f:go.Ref<go._internal.net.http.Http_t_http2goawayframe.T_http2GoAwayFrame>):go.Error {
        @:recv var _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop> = _rl;
        var _cc = (@:checkr _rl ?? throw "null pointer dereference")._cc;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9865"
        (@:checkr _cc ?? throw "null pointer dereference")._t._connPool().markDead(_cc);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9866"
        if ((@:checkr _f ?? throw "null pointer dereference").errCode != ((0u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9868"
            _cc._vlogf(("transport got GOAWAY with error code = %v" : go.GoString), new go.AnyInterface(go.Go.asInterface((@:checkr _f ?? throw "null pointer dereference").errCode, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2errcodedott_http2errcode.__type__godot_internaldotnetdothttpdotHttp_t_http2errcodedotT_http2ErrCode), new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2errcodedott_http2errcode.__type__godot_internaldotnetdothttpdotHttp_t_http2errcodedotT_http2ErrCode)));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9869"
            {
                var _fn = ((@:checkr (@:checkr _cc ?? throw "null pointer dereference")._t ?? throw "null pointer dereference").countError : go.GoString -> Void);
                if (_fn != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9870"
                    _fn((("recv_goaway_" : go.GoString) + (@:checkr _f ?? throw "null pointer dereference").errCode._stringToken()?.__copy__() : go.GoString)?.__copy__());
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9873"
        _cc._setGoAway(_f);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9874"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _streamByID( _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop>, _id:go.GoUInt32):go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream> {
        @:recv var _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop> = _rl;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9844"
            (@:checkr (@:checkr _rl ?? throw "null pointer dereference")._cc ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr (@:checkr _rl ?? throw "null pointer dereference")._cc ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var _cs = ((@:checkr (@:checkr _rl ?? throw "null pointer dereference")._cc ?? throw "null pointer dereference")._streams[_id] ?? (null : go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9847"
            if ((({
                final value = _cs;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && !(@:checkr _cs ?? throw "null pointer dereference")._readAborted : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9848"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return _cs;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9850"
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return null;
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
                return (null : go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>);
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
                return (null : go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _endStreamError( _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop>, _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>, _err:go.Error):Void {
        @:recv var _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop> = _rl;
        (@:checkr _cs ?? throw "null pointer dereference")._readAborted = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9840"
        _cs._abortStream(_err);
    }
    @:keep
    @:tdfield
    static public function _endStream( _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop>, _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>):Void {
        @:recv var _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop> = _rl;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9825"
            if (!(@:checkr _cs ?? throw "null pointer dereference")._readClosed) {
                (@:checkr _cs ?? throw "null pointer dereference")._readClosed = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9831"
                (@:checkr (@:checkr _rl ?? throw "null pointer dereference")._cc ?? throw "null pointer dereference")._mu.lock();
                {
                    final __f__ = (@:checkr (@:checkr _rl ?? throw "null pointer dereference")._cc ?? throw "null pointer dereference")._mu.unlock;
                    __deferstack__.unshift({ ran : false, f : () -> __f__() });
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9833"
                (@:checkr _cs ?? throw "null pointer dereference")._bufPipe._closeWithErrorAndCode(go._internal.io.Io_eof.eOF, _cs._copyTrailers);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9834"
                if ((@:checkr _cs ?? throw "null pointer dereference")._peerClosed != null) (@:checkr _cs ?? throw "null pointer dereference")._peerClosed.__close__();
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
                return;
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
                return;
            };
        };
    }
    @:keep
    @:tdfield
    static public function _processData( _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop>, _f:go.Ref<go._internal.net.http.Http_t_http2dataframe.T_http2DataFrame>):go.Error {
        @:recv var _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop> = _rl;
        var _cc = (@:checkr _rl ?? throw "null pointer dereference")._cc;
        var _cs = _rl._streamByID((@:checkr _f ?? throw "null pointer dereference")._http2FrameHeader.streamID);
        var _data = _f.data();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9710"
        if (({
            final value = _cs;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9711"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            var _neverSent = ((@:checkr _cc ?? throw "null pointer dereference")._nextStreamID : go.GoUInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9713"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9714"
            if (((@:checkr _f ?? throw "null pointer dereference")._http2FrameHeader.streamID >= _neverSent : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9716"
                _cc._logf(("http2: Transport received unsolicited DATA frame; closing connection" : go.GoString));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9717"
                return go.Go.asInterface(((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9725"
            if (((@:checkr _f ?? throw "null pointer dereference")._http2FrameHeader.length_ > (0u32 : go.GoUInt32) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9726"
                (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
                var _ok = ((@:checkr _cc ?? throw "null pointer dereference")._inflow._take((@:checkr _f ?? throw "null pointer dereference")._http2FrameHeader.length_) : Bool);
                var _connAdd = ((@:checkr _cc ?? throw "null pointer dereference")._inflow._add(((@:checkr _f ?? throw "null pointer dereference")._http2FrameHeader.length_ : go.GoInt)) : go.GoInt32);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9729"
                (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9730"
                if (!_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9731"
                    return go.Go.asInterface(((3u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9733"
                if ((_connAdd > (0 : go.GoInt32) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9734"
                    (@:checkr _cc ?? throw "null pointer dereference")._wmu.lock();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9735"
                    (@:checkr _cc ?? throw "null pointer dereference")._fr.writeWindowUpdate((0u32 : go.GoUInt32), (_connAdd : go.GoUInt32));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9736"
                    (@:checkr _cc ?? throw "null pointer dereference")._bw.flush();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9737"
                    (@:checkr _cc ?? throw "null pointer dereference")._wmu.unlock();
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9740"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9742"
        if ((@:checkr _cs ?? throw "null pointer dereference")._readClosed) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9743"
            _cc._logf(("protocol error: received DATA after END_STREAM" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9744"
            _rl._endStreamError(_cs, go.Go.asInterface(({ streamID : (@:checkr _f ?? throw "null pointer dereference")._http2FrameHeader.streamID, code : (1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) } : go._internal.net.http.Http_t_http2streamerror.T_http2StreamError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamerrordott_http2streamerror.__type__godot_internaldotnetdothttpdotHttp_t_http2streamerrordotT_http2StreamError));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9748"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9750"
        if (!(@:checkr _cs ?? throw "null pointer dereference")._firstByte) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9751"
            _cc._logf(("protocol error: received DATA before a HEADERS frame" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9752"
            _rl._endStreamError(_cs, go.Go.asInterface(({ streamID : (@:checkr _f ?? throw "null pointer dereference")._http2FrameHeader.streamID, code : (1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) } : go._internal.net.http.Http_t_http2streamerror.T_http2StreamError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamerrordott_http2streamerror.__type__godot_internaldotnetdothttpdotHttp_t_http2streamerrordotT_http2StreamError));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9756"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9758"
        if (((@:checkr _f ?? throw "null pointer dereference")._http2FrameHeader.length_ > (0u32 : go.GoUInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9759"
            if (((@:checkr _cs ?? throw "null pointer dereference")._isHead && ((_data.length) > (0 : go.GoInt) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9760"
                _cc._logf(("protocol error: received DATA on a HEAD request" : go.GoString));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9761"
                _rl._endStreamError(_cs, go.Go.asInterface(({ streamID : (@:checkr _f ?? throw "null pointer dereference")._http2FrameHeader.streamID, code : (1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) } : go._internal.net.http.Http_t_http2streamerror.T_http2StreamError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamerrordott_http2streamerror.__type__godot_internaldotnetdothttpdotHttp_t_http2streamerrordotT_http2StreamError));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9765"
                return (null : go.Error);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9768"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9769"
            if (!go._internal.net.http.Http__http2takeinflows._http2takeInflows((go.Go.setRef((@:checkr _cc ?? throw "null pointer dereference")._inflow, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2inflowdott_http2inflow.__type__godot_internaldotnetdothttpdotHttp_t_http2inflowdotT_http2inflow })) : go.Ref<go._internal.net.http.Http_t_http2inflow.T_http2inflow>), (go.Go.setRef((@:checkr _cs ?? throw "null pointer dereference")._inflow, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2inflowdott_http2inflow.__type__godot_internaldotnetdothttpdotHttp_t_http2inflowdotT_http2inflow })) : go.Ref<go._internal.net.http.Http_t_http2inflow.T_http2inflow>), (@:checkr _f ?? throw "null pointer dereference")._http2FrameHeader.length_)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9770"
                (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9771"
                return go.Go.asInterface(((3u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError);
            };
            var _refund:go.GoInt = (0 : go.GoInt);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9776"
            {
                var _pad = (((@:checkr _f ?? throw "null pointer dereference")._http2FrameHeader.length_ : go.GoInt) - (_data.length) : go.GoInt);
                if ((_pad > (0 : go.GoInt) : Bool)) {
                    _refund = (_refund + (_pad) : go.GoInt);
                };
            };
            var _didReset = (false : Bool);
            var _err:go.Error = (null : go.Error);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9782"
            if (((_data.length) > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9783"
                {
                    {
                        var __tmp__ = (@:checkr _cs ?? throw "null pointer dereference")._bufPipe.write(_data);
                        _err = @:tmpset0 __tmp__._1;
                    };
                    if (_err != null) {
                        _didReset = true;
                        _refund = (_refund + ((_data.length)) : go.GoInt);
                    };
                };
            };
            var _sendConn = ((@:checkr _cc ?? throw "null pointer dereference")._inflow._add(_refund) : go.GoInt32);
            var _sendStream:go.GoInt32 = (0 : go.GoInt32);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9793"
            if (!_didReset) {
                _sendStream = (@:checkr _cs ?? throw "null pointer dereference")._inflow._add(_refund);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9796"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9798"
            if (((_sendConn > (0 : go.GoInt32) : Bool) || (_sendStream > (0 : go.GoInt32) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9799"
                (@:checkr _cc ?? throw "null pointer dereference")._wmu.lock();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9800"
                if ((_sendConn > (0 : go.GoInt32) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9801"
                    (@:checkr _cc ?? throw "null pointer dereference")._fr.writeWindowUpdate((0u32 : go.GoUInt32), (_sendConn : go.GoUInt32));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9803"
                if ((_sendStream > (0 : go.GoInt32) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9804"
                    (@:checkr _cc ?? throw "null pointer dereference")._fr.writeWindowUpdate((@:checkr _cs ?? throw "null pointer dereference").iD, (_sendStream : go.GoUInt32));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9806"
                (@:checkr _cc ?? throw "null pointer dereference")._bw.flush();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9807"
                (@:checkr _cc ?? throw "null pointer dereference")._wmu.unlock();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9810"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9811"
                _rl._endStreamError(_cs, _err);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9812"
                return (null : go.Error);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9816"
        if (_f.streamEnded()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9817"
            _rl._endStream(_cs);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9819"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _processTrailers( _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop>, _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>, _f:go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>):go.Error {
        @:recv var _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop> = _rl;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9581"
        if ((@:checkr _cs ?? throw "null pointer dereference")._pastTrailers) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9583"
            return go.Go.asInterface(((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError);
        };
        (@:checkr _cs ?? throw "null pointer dereference")._pastTrailers = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9586"
        if (!_f.streamEnded()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9589"
            return go.Go.asInterface(((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9591"
        if (((_f.pseudoFields().length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9594"
            return go.Go.asInterface(((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError);
        };
        var _trailer = ((({
            final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
            x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
            {};
            x;
        } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.http.Http_header.Header) : go._internal.net.http.Http_header.Header);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9598"
        if (_f.regularFields() != null) for (__12 => _hf in _f.regularFields()) {
            var _key = (go._internal.net.http.Http__http2canonicalheader._http2canonicalHeader(_hf.name?.__copy__())?.__copy__() : go.GoString);
            _trailer[_key] = ((_trailer[_key] ?? (null : go.Slice<go.GoString>)).__append__(_hf.value?.__copy__()) : go.Slice<go.GoString>);
        };
        (@:checkr _cs ?? throw "null pointer dereference")._trailer = _trailer;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9604"
        _rl._endStream(_cs);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9605"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _handleResponse( _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop>, _cs:go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>, _f:go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } {
        @:recv var _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop> = _rl;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9462"
        if ((@:checkr _f ?? throw "null pointer dereference").truncated) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9463"
            return { _0 : null, _1 : go._internal.net.http.Http__http2errresponseheaderlistsize._http2errResponseHeaderListSize };
        };
        var _status = (_f.pseudoValue(("status" : go.GoString))?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9467"
        if (_status == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9468"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("malformed response from server: missing status pseudo header" : go.GoString)) };
        };
        var __tmp__ = go._internal.strconv.Strconv_atoi.atoi(_status?.__copy__()), _statusCode:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9471"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9472"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("malformed response from server: malformed non-numeric status pseudo header" : go.GoString)) };
        };
        var _regularFields = _f.regularFields();
        var _strs = (new go.Slice<go.GoString>((_regularFields.length : go.GoInt).toBasic(), 0).__setString__() : go.Slice<go.GoString>);
        var _header = ((({
            final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
            x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
            {};
            x;
        } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.http.Http_header.Header) : go._internal.net.http.Http_header.Header);
        var _res = (go.Go.setRef(({ proto : ("HTTP/2.0" : go.GoString), protoMajor : (2 : go.GoInt), header : _header, statusCode : _statusCode, status : ((_status + (" " : go.GoString)?.__copy__() : go.GoString) + go._internal.net.http.Http_statustext.statusText(_statusCode)?.__copy__() : go.GoString)?.__copy__() } : go._internal.net.http.Http_response.Response), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsedotresponse.__type__godot_internaldotnetdothttpdotHttp_responsedotResponse })) : go.Ref<go._internal.net.http.Http_response.Response>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9485"
        if (_regularFields != null) for (__12 => _hf in _regularFields) {
            var _key = (go._internal.net.http.Http__http2canonicalheader._http2canonicalHeader(_hf.name?.__copy__())?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9487"
            if (_key == (("Trailer" : go.GoString))) {
                var _t = ((@:checkr _res ?? throw "null pointer dereference").trailer : go._internal.net.http.Http_header.Header);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9489"
                if (_t == null) {
                    _t = (({
                        final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
                        x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
                        {};
                        x;
                    } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.http.Http_header.Header);
                    (@:checkr _res ?? throw "null pointer dereference").trailer = _t;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9493"
                go._internal.net.http.Http__http2foreachheaderelement._http2foreachHeaderElement(_hf.value?.__copy__(), function(_v:go.GoString):Void {
                    _t[go._internal.net.http.Http__http2canonicalheader._http2canonicalHeader(_v?.__copy__())] = (null : go.Slice<go.GoString>);
                });
            } else {
                var _vv = (_header[_key] ?? (null : go.Slice<go.GoString>));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9498"
                if (((_vv == null) && ((_strs.length) > (0 : go.GoInt) : Bool) : Bool)) {
                    {
                        final __tmp__0 = (_strs.__slice__(0, (1 : go.GoInt), (1 : go.GoInt)) : go.Slice<go.GoString>);
                        final __tmp__1 = (_strs.__slice__((1 : go.GoInt)) : go.Slice<go.GoString>);
                        _vv = @:binopAssign __tmp__0;
                        _strs = @:binopAssign __tmp__1;
                    };
                    _vv[(0 : go.GoInt)] = _hf.value?.__copy__();
                    _header[_key] = _vv;
                } else {
                    _header[_key] = (_vv.__append__(_hf.value?.__copy__()) : go.Slice<go.GoString>);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9512"
        if (((_statusCode >= (100 : go.GoInt) : Bool) && (_statusCode <= (199 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9513"
            if (_f.streamEnded()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9514"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("1xx informational response with END_STREAM flag" : go.GoString)) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9516"
            (@:checkr _cs ?? throw "null pointer dereference")._num1xx++;
            {};
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9518"
            if (((@:checkr _cs ?? throw "null pointer dereference")._num1xx > (5 : go.GoUInt8) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9519"
                return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("http2: too many 1xx informational responses" : go.GoString)) };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9521"
            {
                var _fn = (_cs._get1xxTraceFunc() : (go.GoInt, go._internal.net.textproto.Textproto_mimeheader.MIMEHeader) -> go.Error);
                if (_fn != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9522"
                    {
                        var _err = (_fn(_statusCode, (_header : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader)) : go.Error);
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9523"
                            return { _0 : null, _1 : _err };
                        };
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9526"
            if (_statusCode == ((100 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9527"
                go._internal.net.http.Http__http2tracegot100continue._http2traceGot100Continue((@:checkr _cs ?? throw "null pointer dereference")._trace);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9528"
                {
                    var __select__ = true;
                    var __c__0 = (@:checkr _cs ?? throw "null pointer dereference")._on100;
                    while (__select__) {
                        if ((@:checkr _cs ?? throw "null pointer dereference")._on100 != null && __c__0.__isSend__(true)) {
                            __select__ = false;
                            {
                                __c__0.__send__(({  } : go._internal.net.http.Http_t__struct_0.T__struct_0));
                                {};
                            };
                        } else {
                            __select__ = false;
                            {};
                        };
                        #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                        go._internal.internal.Async.tick();
                    };
                    __c__0.__reset__();
                };
            };
            (@:checkr _cs ?? throw "null pointer dereference")._pastHeaders = false;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9534"
            return { _0 : null, _1 : (null : go.Error) };
        };
        (@:checkr _res ?? throw "null pointer dereference").contentLength = (-1i64 : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9538"
        {
            var _clens = ((@:checkr _res ?? throw "null pointer dereference").header[("Content-Length" : go.GoString)] ?? (null : go.Slice<go.GoString>));
            if ((_clens.length) == ((1 : go.GoInt))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9539"
                {
                    var __tmp__ = go._internal.strconv.Strconv_parseuint.parseUint(_clens[(0 : go.GoInt)]?.__copy__(), (10 : go.GoInt), (63 : go.GoInt)), _cl:go.GoUInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                    if (_err == null) {
                        (@:checkr _res ?? throw "null pointer dereference").contentLength = (_cl : go.GoInt64);
                    } else {};
                };
            } else if (((_clens.length) > (1 : go.GoInt) : Bool)) {} else if ((_f.streamEnded() && !(@:checkr _cs ?? throw "null pointer dereference")._isHead : Bool)) {
                (@:checkr _res ?? throw "null pointer dereference").contentLength = (0i64 : go.GoInt64);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9552"
        if ((@:checkr _cs ?? throw "null pointer dereference")._isHead) {
            (@:checkr _res ?? throw "null pointer dereference").body = go._internal.net.http.Http__http2nobody._http2noBody;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9554"
            return { _0 : _res, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9557"
        if (_f.streamEnded()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9558"
            if (((@:checkr _res ?? throw "null pointer dereference").contentLength > (0i64 : go.GoInt64) : Bool)) {
                (@:checkr _res ?? throw "null pointer dereference").body = go.Go.asInterface((new go._internal.net.http.Http_t_http2missingbody.T_http2missingBody() : go._internal.net.http.Http_t_http2missingbody.T_http2missingBody), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2missingbodydott_http2missingbody.__type__godot_internaldotnetdothttpdotHttp_t_http2missingbodydotT_http2missingBody);
            } else {
                (@:checkr _res ?? throw "null pointer dereference").body = go._internal.net.http.Http__http2nobody._http2noBody;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9563"
            return { _0 : _res, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9566"
        (@:checkr _cs ?? throw "null pointer dereference")._bufPipe._setBuffer(go.Go.asInterface((go.Go.setRef(({ _expected : (@:checkr _res ?? throw "null pointer dereference").contentLength } : go._internal.net.http.Http_t_http2databuffer.T_http2dataBuffer), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2databufferdott_http2databuffer.__type__godot_internaldotnetdothttpdotHttp_t_http2databufferdotT_http2dataBuffer })) : go.Ref<go._internal.net.http.Http_t_http2databuffer.T_http2dataBuffer>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2databufferdott_http2databuffer.__type__godot_internaldotnetdothttpdotHttp_t_http2databufferdotT_http2dataBuffer })));
        (@:checkr _cs ?? throw "null pointer dereference")._bytesRemain = (@:checkr _res ?? throw "null pointer dereference").contentLength;
        (@:checkr _res ?? throw "null pointer dereference").body = go.Go.asInterface((new go._internal.net.http.Http_t_http2transportresponsebody.T_http2transportResponseBody(_cs) : go._internal.net.http.Http_t_http2transportresponsebody.T_http2transportResponseBody), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2transportresponsebodydott_http2transportresponsebody.__type__godot_internaldotnetdothttpdotHttp_t_http2transportresponsebodydotT_http2transportResponseBody);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9570"
        if (((@:checkr _cs ?? throw "null pointer dereference")._requestedGzip && go._internal.net.http.Http__http2asciiequalfold._http2asciiEqualFold((@:checkr _res ?? throw "null pointer dereference").header.get(("Content-Encoding" : go.GoString))?.__copy__(), ("gzip" : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9571"
            (@:checkr _res ?? throw "null pointer dereference").header.del(("Content-Encoding" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9572"
            (@:checkr _res ?? throw "null pointer dereference").header.del(("Content-Length" : go.GoString));
            (@:checkr _res ?? throw "null pointer dereference").contentLength = (-1i64 : go.GoInt64);
            (@:checkr _res ?? throw "null pointer dereference").body = go.Go.asInterface((go.Go.setRef(({ _body : (@:checkr _res ?? throw "null pointer dereference").body } : go._internal.net.http.Http_t_http2gzipreader.T_http2gzipReader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2gzipreaderdott_http2gzipreader.__type__godot_internaldotnetdothttpdotHttp_t_http2gzipreaderdotT_http2gzipReader })) : go.Ref<go._internal.net.http.Http_t_http2gzipreader.T_http2gzipReader>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2gzipreaderdott_http2gzipreader.__type__godot_internaldotnetdothttpdotHttp_t_http2gzipreaderdotT_http2gzipReader }));
            (@:checkr _res ?? throw "null pointer dereference").uncompressed = true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9577"
        return { _0 : _res, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _processHeaders( _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop>, _f:go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>):go.Error {
        @:recv var _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop> = _rl;
        var _cs = _rl._streamByID((@:checkr _f ?? throw "null pointer dereference")._http2HeadersFrame._http2FrameHeader.streamID);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9399"
        if (({
            final value = _cs;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9403"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9405"
        if ((@:checkr _cs ?? throw "null pointer dereference")._readClosed) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9406"
            _rl._endStreamError(_cs, go.Go.asInterface(({ streamID : (@:checkr _f ?? throw "null pointer dereference")._http2HeadersFrame._http2FrameHeader.streamID, code : (1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode), cause : go._internal.errors.Errors_new_.new_(("protocol error: headers after END_STREAM" : go.GoString)) } : go._internal.net.http.Http_t_http2streamerror.T_http2StreamError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamerrordott_http2streamerror.__type__godot_internaldotnetdothttpdotHttp_t_http2streamerrordotT_http2StreamError));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9411"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9413"
        if (!(@:checkr _cs ?? throw "null pointer dereference")._firstByte) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9414"
            if (({
                final value = (@:checkr _cs ?? throw "null pointer dereference")._trace;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9419"
                go._internal.net.http.Http__http2tracefirstresponsebyte._http2traceFirstResponseByte((@:checkr _cs ?? throw "null pointer dereference")._trace);
            };
            (@:checkr _cs ?? throw "null pointer dereference")._firstByte = true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9423"
        if (!(@:checkr _cs ?? throw "null pointer dereference")._pastHeaders) {
            (@:checkr _cs ?? throw "null pointer dereference")._pastHeaders = true;
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9426"
            return _rl._processTrailers(_cs, _f);
        };
        var __tmp__ = _rl._handleResponse(_cs, _f), _res:go.Ref<go._internal.net.http.Http_response.Response> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9430"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9431"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _1 : true };
                } catch(__exception__) {
                    { _0 : ((0 : go.GoUInt32) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _1 : false };
                }, __12 = __tmp__._0, _ok = __tmp__._1;
                if (_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9432"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9435"
            _rl._endStreamError(_cs, go.Go.asInterface(({ streamID : (@:checkr _f ?? throw "null pointer dereference")._http2HeadersFrame._http2FrameHeader.streamID, code : (1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode), cause : _err } : go._internal.net.http.Http_t_http2streamerror.T_http2StreamError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamerrordott_http2streamerror.__type__godot_internaldotnetdothttpdotHttp_t_http2streamerrordotT_http2StreamError));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9440"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9442"
        if (({
            final value = _res;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9444"
            return (null : go.Error);
        };
        (@:checkr _cs ?? throw "null pointer dereference")._resTrailer = (go.Go.setRef((@:checkr _res ?? throw "null pointer dereference").trailer, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader })) : go.Ref<go._internal.net.http.Http_header.Header>);
        (@:checkr _cs ?? throw "null pointer dereference")._res = _res;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9448"
        if ((@:checkr _cs ?? throw "null pointer dereference")._respHeaderRecv != null) (@:checkr _cs ?? throw "null pointer dereference")._respHeaderRecv.__close__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9449"
        if (_f.streamEnded()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9450"
            _rl._endStream(_cs);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9452"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _run( _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop>):go.Error {
        @:recv var _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop> = _rl;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var _cc = (@:checkr _rl ?? throw "null pointer dereference")._cc;
            var _gotSettings = (false : Bool);
            var _readIdleTimeout = ((@:checkr (@:checkr _cc ?? throw "null pointer dereference")._t ?? throw "null pointer dereference").readIdleTimeout : go._internal.time.Time_duration.Duration);
            var _t:go.Ref<go._internal.time.Time_timer.Timer> = (null : go.Ref<go._internal.time.Time_timer.Timer>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9333"
            if (_readIdleTimeout != ((0i64 : go._internal.time.Time_duration.Duration))) {
                _t = go._internal.time.Time_afterfunc.afterFunc(_readIdleTimeout, _cc._healthCheck);
                {
                    final __f__ = _t.stop;
                    __deferstack__.unshift({ ran : false, f : () -> __f__() });
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9337"
            while (true) {
                var __tmp__ = (@:checkr _cc ?? throw "null pointer dereference")._fr.readFrame(), _f:go._internal.net.http.Http_t_http2frame.T_http2Frame = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9339"
                if (({
                    final value = _t;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                })) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9340"
                    _t.reset(_readIdleTimeout);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9342"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9343"
                    _cc._vlogf(("http2: Transport readFrame error on conn %p: (%T) %v" : go.GoString), new go.AnyInterface(go.Go.asInterface(_cc, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconndott_http2clientconn.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconndotT_http2ClientConn), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconndott_http2clientconn.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconndotT_http2ClientConn }))), ({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), ({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9345"
                {
                    var __tmp__ = @:castTranslate try {
                        { _0 : (go.Go.typeAssert(({
                            final __t__ = _err;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamerrordott_http2streamerror.__type__godot_internaldotnetdothttpdotHttp_t_http2streamerrordotT_http2StreamError) : go._internal.net.http.Http_t_http2streamerror.T_http2StreamError), _1 : true };
                    } catch(__exception__) {
                        { _0 : ({} : go._internal.net.http.Http_t_http2streamerror.T_http2StreamError), _1 : false };
                    }, _se = __tmp__._0, _ok = __tmp__._1;
                    if (_ok) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9346"
                        {
                            var _cs = _rl._streamByID(_se.streamID);
                            if (({
                                final value = _cs;
                                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                            })) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9347"
                                if (_se.cause == null) {
                                    _se.cause = (@:checkr (@:checkr _cc ?? throw "null pointer dereference")._fr ?? throw "null pointer dereference")._errDetail;
                                };
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9350"
                                _rl._endStreamError(_cs, go.Go.asInterface(_se, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamerrordott_http2streamerror.__type__godot_internaldotnetdothttpdotHttp_t_http2streamerrordotT_http2StreamError));
                            };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9352"
                        continue;
                    } else if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9354"
                        _cc._countReadFrameError(_err);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9355"
                        {
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return _err;
                        };
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9357"
                if (go._internal.net.http.Http__http2verboselogs._http2VerboseLogs) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9358"
                    _cc._vlogf(("http2: Transport received %s" : go.GoString), new go.AnyInterface(go._internal.net.http.Http__http2summarizeframe._http2summarizeFrame(_f), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9360"
                if (!_gotSettings) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9361"
                    {
                        var __tmp__ = @:castTranslate try {
                            { _0 : (go.Go.typeAssert(({
                                final __t__ = _f;
                                if (__t__ == null) {
                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framedott_http2frame.__type__godot_internaldotnetdothttpdotHttp_t_http2framedotT_http2Frame)).__setNil__();
                                } else {
                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                };
                            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2settingsframedott_http2settingsframe.__type__godot_internaldotnetdothttpdotHttp_t_http2settingsframedotT_http2SettingsFrame })) : go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame>), _1 : true };
                        } catch(__exception__) {
                            { _0 : (null : go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame>), _1 : false };
                        }, __12 = __tmp__._0, _ok = __tmp__._1;
                        if (!_ok) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9362"
                            _cc._logf(("protocol error: received %T before a SETTINGS frame" : go.GoString), ({
                                final __t__ = _f;
                                if (__t__ == null) {
                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framedott_http2frame.__type__godot_internaldotnetdothttpdotHttp_t_http2framedotT_http2Frame)).__setNil__();
                                } else {
                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                };
                            }));
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9363"
                            {
                                final __ret__:go.Error = go.Go.asInterface(((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode) : go._internal.net.http.Http_t_http2connectionerror.T_http2ConnectionError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionerrordott_http2connectionerror.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionerrordotT_http2ConnectionError);
                                for (defer in __deferstack__) {
                                    if (defer.ran) continue;
                                    defer.ran = true;
                                    defer.f();
                                };
                                return __ret__;
                            };
                        };
                    };
                    _gotSettings = true;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9368"
                {
                    final __type__ = _f;
                    if (go.Go.typeEquals(({
                        final __t__ = __type__;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framedott_http2frame.__type__godot_internaldotnetdothttpdotHttp_t_http2framedotT_http2Frame)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2metaheadersframedott_http2metaheadersframe.__type__godot_internaldotnetdothttpdotHttp_t_http2metaheadersframedotT_http2MetaHeadersFrame }))) {
                        var _f:go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2metaheadersframe.T_http2MetaHeadersFrame>) : __type__.__underlying__().value);
                        _err = _rl._processHeaders(_f);
                    } else if (go.Go.typeEquals(({
                        final __t__ = __type__;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framedott_http2frame.__type__godot_internaldotnetdothttpdotHttp_t_http2framedotT_http2Frame)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2dataframedott_http2dataframe.__type__godot_internaldotnetdothttpdotHttp_t_http2dataframedotT_http2DataFrame }))) {
                        var _f:go.Ref<go._internal.net.http.Http_t_http2dataframe.T_http2DataFrame> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2dataframe.T_http2DataFrame>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_t_http2dataframe.T_http2DataFrame>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2dataframe.T_http2DataFrame>) : __type__.__underlying__().value);
                        _err = _rl._processData(_f);
                    } else if (go.Go.typeEquals(({
                        final __t__ = __type__;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framedott_http2frame.__type__godot_internaldotnetdothttpdotHttp_t_http2framedotT_http2Frame)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2goawayframedott_http2goawayframe.__type__godot_internaldotnetdothttpdotHttp_t_http2goawayframedotT_http2GoAwayFrame }))) {
                        var _f:go.Ref<go._internal.net.http.Http_t_http2goawayframe.T_http2GoAwayFrame> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2goawayframe.T_http2GoAwayFrame>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_t_http2goawayframe.T_http2GoAwayFrame>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2goawayframe.T_http2GoAwayFrame>) : __type__.__underlying__().value);
                        _err = _rl._processGoAway(_f);
                    } else if (go.Go.typeEquals(({
                        final __t__ = __type__;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framedott_http2frame.__type__godot_internaldotnetdothttpdotHttp_t_http2framedotT_http2Frame)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2rststreamframedott_http2rststreamframe.__type__godot_internaldotnetdothttpdotHttp_t_http2rststreamframedotT_http2RSTStreamFrame }))) {
                        var _f:go.Ref<go._internal.net.http.Http_t_http2rststreamframe.T_http2RSTStreamFrame> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2rststreamframe.T_http2RSTStreamFrame>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_t_http2rststreamframe.T_http2RSTStreamFrame>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2rststreamframe.T_http2RSTStreamFrame>) : __type__.__underlying__().value);
                        _err = _rl._processResetStream(_f);
                    } else if (go.Go.typeEquals(({
                        final __t__ = __type__;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framedott_http2frame.__type__godot_internaldotnetdothttpdotHttp_t_http2framedotT_http2Frame)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2settingsframedott_http2settingsframe.__type__godot_internaldotnetdothttpdotHttp_t_http2settingsframedotT_http2SettingsFrame }))) {
                        var _f:go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame>) : __type__.__underlying__().value);
                        _err = _rl._processSettings(_f);
                    } else if (go.Go.typeEquals(({
                        final __t__ = __type__;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framedott_http2frame.__type__godot_internaldotnetdothttpdotHttp_t_http2framedotT_http2Frame)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2pushpromiseframedott_http2pushpromiseframe.__type__godot_internaldotnetdothttpdotHttp_t_http2pushpromiseframedotT_http2PushPromiseFrame }))) {
                        var _f:go.Ref<go._internal.net.http.Http_t_http2pushpromiseframe.T_http2PushPromiseFrame> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2pushpromiseframe.T_http2PushPromiseFrame>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_t_http2pushpromiseframe.T_http2PushPromiseFrame>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2pushpromiseframe.T_http2PushPromiseFrame>) : __type__.__underlying__().value);
                        _err = _rl._processPushPromise(_f);
                    } else if (go.Go.typeEquals(({
                        final __t__ = __type__;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framedott_http2frame.__type__godot_internaldotnetdothttpdotHttp_t_http2framedotT_http2Frame)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2windowupdateframedott_http2windowupdateframe.__type__godot_internaldotnetdothttpdotHttp_t_http2windowupdateframedotT_http2WindowUpdateFrame }))) {
                        var _f:go.Ref<go._internal.net.http.Http_t_http2windowupdateframe.T_http2WindowUpdateFrame> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2windowupdateframe.T_http2WindowUpdateFrame>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_t_http2windowupdateframe.T_http2WindowUpdateFrame>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2windowupdateframe.T_http2WindowUpdateFrame>) : __type__.__underlying__().value);
                        _err = _rl._processWindowUpdate(_f);
                    } else if (go.Go.typeEquals(({
                        final __t__ = __type__;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framedott_http2frame.__type__godot_internaldotnetdothttpdotHttp_t_http2framedotT_http2Frame)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2pingframedott_http2pingframe.__type__godot_internaldotnetdothttpdotHttp_t_http2pingframedotT_http2PingFrame }))) {
                        var _f:go.Ref<go._internal.net.http.Http_t_http2pingframe.T_http2PingFrame> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2pingframe.T_http2PingFrame>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_t_http2pingframe.T_http2PingFrame>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_t_http2pingframe.T_http2PingFrame>) : __type__.__underlying__().value);
                        _err = _rl._processPing(_f);
                    } else {
                        var _f:go._internal.net.http.Http_t_http2frame.T_http2Frame = __type__ == null ? (null : go._internal.net.http.Http_t_http2frame.T_http2Frame) : cast __type__;
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9386"
                        _cc._logf(("Transport: unhandled response frame type %T" : go.GoString), ({
                            final __t__ = _f;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framedott_http2frame.__type__godot_internaldotnetdothttpdotHttp_t_http2framedotT_http2Frame)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }));
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9388"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9389"
                    if (go._internal.net.http.Http__http2verboselogs._http2VerboseLogs) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9390"
                        _cc._vlogf(("http2: Transport conn %p received error from processing frame %v: %v" : go.GoString), new go.AnyInterface(go.Go.asInterface(_cc, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconndott_http2clientconn.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconndotT_http2ClientConn), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconndott_http2clientconn.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconndotT_http2ClientConn }))), new go.AnyInterface(go._internal.net.http.Http__http2summarizeframe._http2summarizeFrame(_f), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), ({
                            final __t__ = _err;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }));
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9392"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return _err;
                    };
                };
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
                return (null : go.Error);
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
                return (null : go.Error);
            };
        };
    }
    @:keep
    @:tdfield
    static public function _cleanup( _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop>):Void {
        @:recv var _rl:go.Ref<go._internal.net.http.Http_t_http2clientconnreadloop.T_http2clientConnReadLoop> = _rl;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var _cc = (@:checkr _rl ?? throw "null pointer dereference")._cc;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9264"
            (@:checkr _cc ?? throw "null pointer dereference")._t._connPool().markDead(_cc);
            {
                final __f__ = _cc._closeConn;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            {
                var _a0 = (@:checkr _cc ?? throw "null pointer dereference")._readerDone;
                __deferstack__.unshift({ ran : false, f : () -> if (_a0 != null) _a0.__close__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9268"
            if (({
                final value = (@:checkr _cc ?? throw "null pointer dereference")._idleTimer;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9269"
                (@:checkr _cc ?? throw "null pointer dereference")._idleTimer.stop();
            };
            var _err = ((@:checkr _cc ?? throw "null pointer dereference")._readerErr : go.Error);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9276"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.lock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9277"
            if ((({
                final value = (@:checkr _cc ?? throw "null pointer dereference")._goAway;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && go._internal.net.http.Http__http2iseofornetreaderror._http2isEOFOrNetReadError(_err) : Bool)) {
                _err = go.Go.asInterface(({ lastStreamID : (@:checkr (@:checkr _cc ?? throw "null pointer dereference")._goAway ?? throw "null pointer dereference").lastStreamID, errCode : (@:checkr (@:checkr _cc ?? throw "null pointer dereference")._goAway ?? throw "null pointer dereference").errCode, debugData : (@:checkr _cc ?? throw "null pointer dereference")._goAwayDebug?.__copy__() } : go._internal.net.http.Http_t_http2goawayerror.T_http2GoAwayError), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2goawayerrordott_http2goawayerror.__type__godot_internaldotnetdothttpdotHttp_t_http2goawayerrordotT_http2GoAwayError);
            } else if (({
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
                _err = go._internal.io.Io_errunexpectedeof.errUnexpectedEOF;
            };
            (@:checkr _cc ?? throw "null pointer dereference")._closed = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9288"
            if ((@:checkr _cc ?? throw "null pointer dereference")._streams != null) for (__12 => _cs in (@:checkr _cc ?? throw "null pointer dereference")._streams) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9289"
                {
                    var __select__ = true;
                    var __c__0 = null;
                    while (__select__) {
                        if ({
                            if (__c__0 == null) {
                                __c__0 = (@:checkr _cs ?? throw "null pointer dereference")._peerClosed;
                            };
                            __c__0 != null && __c__0.__isGet__(true);
                        }) {
                            __select__ = false;
                            {
                                __c__0.__get__();
                                {};
                            };
                        } else {
                            __select__ = false;
                            {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9294"
                                _cs._abortStreamLocked(_err);
                            };
                        };
                        #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                        go._internal.internal.Async.tick();
                    };
                    __c__0.__reset__();
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9297"
            (@:checkr _cc ?? throw "null pointer dereference")._cond.broadcast();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L9298"
            (@:checkr _cc ?? throw "null pointer dereference")._mu.unlock();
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
                return;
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
                return;
            };
        };
    }
}
