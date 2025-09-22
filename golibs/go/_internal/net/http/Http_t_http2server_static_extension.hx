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
@:keep @:allow(go._internal.net.http.Http.T_http2Server_asInterface) class T_http2Server_static_extension {
    @:keep
    @:tdfield
    static public function serveConn( _s:go.Ref<go._internal.net.http.Http_t_http2server.T_http2Server>, _c:go._internal.net.Net_conn.Conn, _opts:go.Ref<go._internal.net.http.Http_t_http2serveconnopts.T_http2ServeConnOpts>):Void {
        @:recv var _s:go.Ref<go._internal.net.http.Http_t_http2server.T_http2Server> = _s;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            var __tmp__ = go._internal.net.http.Http__http2serverconnbasecontext._http2serverConnBaseContext(_c, _opts), _baseCtx:go._internal.context.Context_context.Context = __tmp__._0, _cancel:() -> Void = __tmp__._1;
            {
                final __f__ = _cancel;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var _sc = (go.Go.setRef(({ _srv : _s, _hs : _opts._baseConfig(), _conn : _c, _baseCtx : _baseCtx, _remoteAddrStr : (_c.remoteAddr().string() : go.GoString)?.__copy__(), _bw : go._internal.net.http.Http__http2newbufferedwriter._http2newBufferedWriter(_c), _handler : _opts._handler(), _streams : (({
                final x = new go.GoMap.GoIntMap<go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>>();
                x.__defaultValue__ = () -> (null : go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>);
                {};
                x;
            } : go.GoMap<go.GoUInt32, go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>>) : go.GoMap<go.GoUInt32, go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>>), _readFrameCh : (new go.Chan<go._internal.net.http.Http_t_http2readframeresult.T_http2readFrameResult>(0, () -> ({} : go._internal.net.http.Http_t_http2readframeresult.T_http2readFrameResult)) : go.Chan<go._internal.net.http.Http_t_http2readframeresult.T_http2readFrameResult>), _wantWriteFrameCh : (new go.Chan<go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest>((8 : go.GoInt).toBasic(), () -> ({} : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest)) : go.Chan<go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest>), _serveMsgCh : (new go.Chan<go.AnyInterface>((8 : go.GoInt).toBasic(), () -> (null : go.AnyInterface)) : go.Chan<go.AnyInterface>), _wroteFrameCh : (new go.Chan<go._internal.net.http.Http_t_http2framewriteresult.T_http2frameWriteResult>((1 : go.GoInt).toBasic(), () -> ({} : go._internal.net.http.Http_t_http2framewriteresult.T_http2frameWriteResult)) : go.Chan<go._internal.net.http.Http_t_http2framewriteresult.T_http2frameWriteResult>), _bodyReadCh : (new go.Chan<go._internal.net.http.Http_t_http2bodyreadmsg.T_http2bodyReadMsg>(0, () -> ({} : go._internal.net.http.Http_t_http2bodyreadmsg.T_http2bodyReadMsg)) : go.Chan<go._internal.net.http.Http_t_http2bodyreadmsg.T_http2bodyReadMsg>), _doneServing : (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>(0, () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>), _clientMaxStreams : (-1u32 : go.GoUInt32), _advMaxStreams : _s._maxConcurrentStreams(), _initialStreamSendWindowSize : (65535 : go.GoInt32), _maxFrameSize : (16384 : go.GoInt32), _serveG : go._internal.net.http.Http__http2newgoroutinelock._http2newGoroutineLock(), _pushEnabled : true, _sawClientPreface : (@:checkr _opts ?? throw "null pointer dereference").sawClientPreface } : go._internal.net.http.Http_t_http2serverconn.T_http2serverConn), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2serverconndott_http2serverconn.__type__godot_internaldotnetdothttpdotHttp_t_http2serverconndotT_http2serverConn })) : go.Ref<go._internal.net.http.Http_t_http2serverconn.T_http2serverConn>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4241"
            (@:checkr _s ?? throw "null pointer dereference")._state._registerConn(_sc);
            {
                var _a0 = _sc;
                final __f__ = (@:checkr _s ?? throw "null pointer dereference")._state._unregisterConn;
                __deferstack__.unshift({ ran : false, f : () -> __f__(_a0) });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4249"
            if ((@:checkr (@:checkr _sc ?? throw "null pointer dereference")._hs ?? throw "null pointer dereference").writeTimeout != ((0i64 : go._internal.time.Time_duration.Duration))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4250"
                (@:checkr _sc ?? throw "null pointer dereference")._conn.setWriteDeadline((new go._internal.time.Time_time.Time() : go._internal.time.Time_time.Time));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4253"
            if ((@:checkr _s ?? throw "null pointer dereference").newWriteScheduler != null) {
                (@:checkr _sc ?? throw "null pointer dereference")._writeSched = (@:checkr _s ?? throw "null pointer dereference").newWriteScheduler();
            } else {
                (@:checkr _sc ?? throw "null pointer dereference")._writeSched = go._internal.net.http.Http__http2newroundrobinwritescheduler._http2newRoundRobinWriteScheduler();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4262"
            (@:checkr _sc ?? throw "null pointer dereference")._flow._add((65535 : go.GoInt32));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4263"
            (@:checkr _sc ?? throw "null pointer dereference")._inflow._init((65535 : go.GoInt32));
            (@:checkr _sc ?? throw "null pointer dereference")._hpackEncoder = _internal.golangdotorg.x.net.http2.hpack.Hpack_newencoder.newEncoder(go.Go.asInterface((go.Go.setRef((@:checkr _sc ?? throw "null pointer dereference")._headerWriteBuf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4265"
            (@:checkr _sc ?? throw "null pointer dereference")._hpackEncoder.setMaxDynamicTableSizeLimit(_s._maxEncoderHeaderTableSize());
            var _fr = go._internal.net.http.Http__http2newframer._http2NewFramer(go.Go.asInterface((@:checkr _sc ?? throw "null pointer dereference")._bw, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2bufferedwriterdott_http2bufferedwriter.__type__godot_internaldotnetdothttpdotHttp_t_http2bufferedwriterdotT_http2bufferedWriter })), _c);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4268"
            if ((@:checkr _s ?? throw "null pointer dereference").countError != null) {
                (@:checkr _fr ?? throw "null pointer dereference")._countError = (@:checkr _s ?? throw "null pointer dereference").countError;
            };
            (@:checkr _fr ?? throw "null pointer dereference").readMetaHeaders = _internal.golangdotorg.x.net.http2.hpack.Hpack_newdecoder.newDecoder(_s._maxDecoderHeaderTableSize(), null);
            (@:checkr _fr ?? throw "null pointer dereference").maxHeaderListSize = _sc._maxHeaderListSize();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4273"
            _fr.setMaxReadFrameSize(_s._maxReadFrameSize());
            (@:checkr _sc ?? throw "null pointer dereference")._framer = _fr;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4276"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = _c;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2connectionstaterdott_http2connectionstater.__type__godot_internaldotnetdothttpdotHttp_t_http2connectionstaterdotT_http2connectionStater) : go._internal.net.http.Http_t_http2connectionstater.T_http2connectionStater), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go._internal.net.http.Http_t_http2connectionstater.T_http2connectionStater), _1 : false };
                }, _tc = __tmp__._0, _ok = __tmp__._1;
                if (_ok) {
                    (@:checkr _sc ?? throw "null pointer dereference")._tlsState = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_connectionstate.ConnectionState), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_connectionstatedotconnectionstate.__type__godot_internaldotcryptodottlsdotTls_connectionstatedotConnectionState })) : go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState>);
                    {
                        var __tmp__ = _tc.connectionState()?.__copy__();
                        var x = ((@:checkr _sc ?? throw "null pointer dereference")._tlsState : go._internal.crypto.tls.Tls_connectionstate.ConnectionState);
                        x.version = __tmp__?.version;
                        x.handshakeComplete = __tmp__?.handshakeComplete;
                        x.didResume = __tmp__?.didResume;
                        x.cipherSuite = __tmp__?.cipherSuite;
                        x.negotiatedProtocol = __tmp__?.negotiatedProtocol;
                        x.negotiatedProtocolIsMutual = __tmp__?.negotiatedProtocolIsMutual;
                        x.serverName = __tmp__?.serverName;
                        x.peerCertificates = __tmp__?.peerCertificates;
                        x.verifiedChains = __tmp__?.verifiedChains;
                        x.signedCertificateTimestamps = __tmp__?.signedCertificateTimestamps;
                        x.oCSPResponse = __tmp__?.oCSPResponse;
                        x.tLSUnique = __tmp__?.tLSUnique;
                        x._ekm = __tmp__?._ekm;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4289"
                    if (((@:checkr (@:checkr _sc ?? throw "null pointer dereference")._tlsState ?? throw "null pointer dereference").version < (771 : go.GoUInt16) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4290"
                        _sc._rejectConn((12u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode), ("TLS version too low" : go.GoString));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4291"
                        {
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return;
                        };
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4294"
                    if ((@:checkr (@:checkr _sc ?? throw "null pointer dereference")._tlsState ?? throw "null pointer dereference").serverName == ((go.Go.str() : go.GoString))) {};
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4306"
                    if ((!(@:checkr _s ?? throw "null pointer dereference").permitProhibitedCipherSuites && go._internal.net.http.Http__http2isbadcipher._http2isBadCipher((@:checkr (@:checkr _sc ?? throw "null pointer dereference")._tlsState ?? throw "null pointer dereference").cipherSuite) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4317"
                        _sc._rejectConn((12u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode), go._internal.fmt.Fmt_sprintf.sprintf(("Prohibited TLS 1.2 Cipher Suite: %x" : go.GoString), new go.AnyInterface((@:checkr (@:checkr _sc ?? throw "null pointer dereference")._tlsState ?? throw "null pointer dereference").cipherSuite, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint16_kind))))?.__copy__());
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4318"
                        {
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return;
                        };
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4322"
            if ((@:checkr _opts ?? throw "null pointer dereference").settings != null) {
                var _fr = (go.Go.setRef(({ _http2FrameHeader : ({ _valid : true } : go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader), _p : (@:checkr _opts ?? throw "null pointer dereference").settings } : go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2settingsframedott_http2settingsframe.__type__godot_internaldotnetdothttpdotHttp_t_http2settingsframedotT_http2SettingsFrame })) : go.Ref<go._internal.net.http.Http_t_http2settingsframe.T_http2SettingsFrame>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4327"
                {
                    var _err = (_fr.foreachSetting(_sc._processSetting) : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4328"
                        _sc._rejectConn((1u32 : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode), ("invalid settings" : go.GoString));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4329"
                        {
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return;
                        };
                    };
                };
                (@:checkr _opts ?? throw "null pointer dereference").settings = (null : go.Slice<go.GoUInt8>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4334"
            {
                var _hook = go._internal.net.http.Http__http2testhookgetserverconn._http2testHookGetServerConn;
                if (_hook != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4335"
                    _hook(_sc);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4338"
            if (({
                final value = (@:checkr _opts ?? throw "null pointer dereference").upgradeRequest;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4339"
                _sc._upgradeRequest((@:checkr _opts ?? throw "null pointer dereference").upgradeRequest);
                (@:checkr _opts ?? throw "null pointer dereference").upgradeRequest = null;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4343"
            _sc._serve();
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
    static public function _maxQueuedControlFrames( _s:go.Ref<go._internal.net.http.Http_t_http2server.T_http2Server>):go.GoInt {
        @:recv var _s:go.Ref<go._internal.net.http.Http_t_http2server.T_http2Server> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4018"
        return (10000 : go.GoInt);
    }
    @:keep
    @:tdfield
    static public function _maxEncoderHeaderTableSize( _s:go.Ref<go._internal.net.http.Http_t_http2server.T_http2Server>):go.GoUInt32 {
        @:recv var _s:go.Ref<go._internal.net.http.Http_t_http2server.T_http2Server> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4006"
        {
            var _v = ((@:checkr _s ?? throw "null pointer dereference").maxEncoderHeaderTableSize : go.GoUInt32);
            if ((_v > (0u32 : go.GoUInt32) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4007"
                return _v;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4009"
        return (4096u32 : go.GoUInt32);
    }
    @:keep
    @:tdfield
    static public function _maxDecoderHeaderTableSize( _s:go.Ref<go._internal.net.http.Http_t_http2server.T_http2Server>):go.GoUInt32 {
        @:recv var _s:go.Ref<go._internal.net.http.Http_t_http2server.T_http2Server> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3999"
        {
            var _v = ((@:checkr _s ?? throw "null pointer dereference").maxDecoderHeaderTableSize : go.GoUInt32);
            if ((_v > (0u32 : go.GoUInt32) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4000"
                return _v;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L4002"
        return (4096u32 : go.GoUInt32);
    }
    @:keep
    @:tdfield
    static public function _maxConcurrentStreams( _s:go.Ref<go._internal.net.http.Http_t_http2server.T_http2Server>):go.GoUInt32 {
        @:recv var _s:go.Ref<go._internal.net.http.Http_t_http2server.T_http2Server> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3992"
        {
            var _v = ((@:checkr _s ?? throw "null pointer dereference").maxConcurrentStreams : go.GoUInt32);
            if ((_v > (0u32 : go.GoUInt32) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3993"
                return _v;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3995"
        return (250u32 : go.GoUInt32);
    }
    @:keep
    @:tdfield
    static public function _maxReadFrameSize( _s:go.Ref<go._internal.net.http.Http_t_http2server.T_http2Server>):go.GoUInt32 {
        @:recv var _s:go.Ref<go._internal.net.http.Http_t_http2server.T_http2Server> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3985"
        {
            var _v = ((@:checkr _s ?? throw "null pointer dereference").maxReadFrameSize : go.GoUInt32);
            if (((_v >= (16384u32 : go.GoUInt32) : Bool) && (_v <= (16777215u32 : go.GoUInt32) : Bool) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3986"
                return _v;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3988"
        return (1048576u32 : go.GoUInt32);
    }
    @:keep
    @:tdfield
    static public function _initialStreamRecvWindowSize( _s:go.Ref<go._internal.net.http.Http_t_http2server.T_http2Server>):go.GoInt32 {
        @:recv var _s:go.Ref<go._internal.net.http.Http_t_http2server.T_http2Server> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3978"
        if (((@:checkr _s ?? throw "null pointer dereference").maxUploadBufferPerStream > (0 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3979"
            return (@:checkr _s ?? throw "null pointer dereference").maxUploadBufferPerStream;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3981"
        return (1048576 : go.GoInt32);
    }
    @:keep
    @:tdfield
    static public function _initialConnRecvWindowSize( _s:go.Ref<go._internal.net.http.Http_t_http2server.T_http2Server>):go.GoInt32 {
        @:recv var _s:go.Ref<go._internal.net.http.Http_t_http2server.T_http2Server> = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3971"
        if (((@:checkr _s ?? throw "null pointer dereference").maxUploadBufferPerConnection >= (65535 : go.GoInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3972"
            return (@:checkr _s ?? throw "null pointer dereference").maxUploadBufferPerConnection;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3974"
        return (1048576 : go.GoInt32);
    }
}
