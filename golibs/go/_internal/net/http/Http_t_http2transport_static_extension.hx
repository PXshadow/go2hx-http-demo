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
@:keep @:allow(go._internal.net.http.Http.T_http2Transport_asInterface) class T_http2Transport_static_extension {
    @:keep
    @:tdfield
    static public function _idleConnTimeout( _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>):go._internal.time.Time_duration.Duration {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10210"
        if (({
            final value = (@:checkr _t ?? throw "null pointer dereference")._t1;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10211"
            return (@:checkr (@:checkr _t ?? throw "null pointer dereference")._t1 ?? throw "null pointer dereference").idleConnTimeout;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10213"
        return (0i64 : go._internal.time.Time_duration.Duration);
    }
    @:keep
    @:tdfield
    static public function _logf( _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>, _format:go.GoString, _args:haxe.Rest<go.AnyInterface>):Void {
        var _args = new go.Slice<go.AnyInterface>(_args.length, 0, ..._args);
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10110"
        go._internal.log.Log_printf.printf(_format?.__copy__(), ...(_args : Array<go.AnyInterface>));
    }
    @:keep
    @:tdfield
    static public function _vlogf( _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>, _format:go.GoString, _args:haxe.Rest<go.AnyInterface>):Void {
        var _args = new go.Slice<go.AnyInterface>(_args.length, 0, ..._args);
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10104"
        if (go._internal.net.http.Http__http2verboselogs._http2VerboseLogs) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10105"
            _t._logf(_format?.__copy__(), ...(_args : Array<go.AnyInterface>));
        };
    }
    @:keep
    @:tdfield
    static public function _newClientConn( _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>, _c:go._internal.net.Net_conn.Conn, _singleUse:Bool):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; } {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = _t;
        var _cc = (go.Go.setRef(({ _t : _t, _tconn : _c, _readerDone : (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>(0, () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>), _nextStreamID : (1u32 : go.GoUInt32), _maxFrameSize : (16384u32 : go.GoUInt32), _initialWindowSize : (65535u32 : go.GoUInt32), _maxConcurrentStreams : (100u32 : go.GoUInt32), _peerMaxHeaderListSize : (-1i64 : go.GoUInt64), _streams : (({
            final x = new go.GoMap.GoIntMap<go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>>();
            x.__defaultValue__ = () -> (null : go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>);
            {};
            x;
        } : go.GoMap<go.GoUInt32, go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>>) : go.GoMap<go.GoUInt32, go.Ref<go._internal.net.http.Http_t_http2clientstream.T_http2clientStream>>), _singleUse : _singleUse, _wantSettingsAck : true, _pings : (({
            final x = new go.GoMap.GoObjectMap<go.GoArray<go.GoUInt8>, go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>>();
            x.t = new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 8));
            x.__defaultValue__ = () -> (null : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>);
            {};
            cast x;
        } : go.GoMap<go.GoArray<go.GoUInt8>, go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>>) : go.GoMap<go.GoArray<go.GoUInt8>, go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>>), _reqHeaderMu : (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>((1 : go.GoInt).toBasic(), () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>) } : go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconndott_http2clientconn.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconndotT_http2ClientConn })) : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7838"
        {
            var _d = (_t._idleConnTimeout() : go._internal.time.Time_duration.Duration);
            if (_d != ((0i64 : go._internal.time.Time_duration.Duration))) {
                (@:checkr _cc ?? throw "null pointer dereference")._idleTimeout = _d;
                (@:checkr _cc ?? throw "null pointer dereference")._idleTimer = go._internal.time.Time_afterfunc.afterFunc(_d, _cc._onIdleTimeout);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7842"
        if (go._internal.net.http.Http__http2verboselogs._http2VerboseLogs) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7843"
            _t._vlogf(("http2: Transport creating client conn %p to %v" : go.GoString), new go.AnyInterface(go.Go.asInterface(_cc, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconndott_http2clientconn.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconndotT_http2ClientConn), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconndott_http2clientconn.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconndotT_http2ClientConn }))), ({
                final __t__ = _c.remoteAddr();
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_addrdotaddr.__type__godot_internaldotnetdotNet_addrdotAddr)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }));
        };
        (@:checkr _cc ?? throw "null pointer dereference")._cond = go._internal.sync.Sync_newcond.newCond(go.Go.asInterface((go.Go.setRef((@:checkr _cc ?? throw "null pointer dereference")._mu, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex })) : go.Ref<go._internal.sync.Sync_mutex.Mutex>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex })));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7847"
        (@:checkr _cc ?? throw "null pointer dereference")._flow._add((65535 : go.GoInt32));
        (@:checkr _cc ?? throw "null pointer dereference")._bw = go._internal.bufio.Bufio_newwriter.newWriter(go.Go.asInterface(({ _conn : _c, _timeout : (@:checkr _t ?? throw "null pointer dereference").writeByteTimeout, _err : (go.Go.setRef((@:checkr _cc ?? throw "null pointer dereference")._werr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError })) : go.Ref<go.Error>) } : go._internal.net.http.Http_t_http2stickyerrwriter.T_http2stickyErrWriter), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2stickyerrwriterdott_http2stickyerrwriter.__type__godot_internaldotnetdothttpdotHttp_t_http2stickyerrwriterdotT_http2stickyErrWriter));
        (@:checkr _cc ?? throw "null pointer dereference")._br = go._internal.bufio.Bufio_newreader.newReader(_c);
        (@:checkr _cc ?? throw "null pointer dereference")._fr = go._internal.net.http.Http__http2newframer._http2NewFramer(go.Go.asInterface((@:checkr _cc ?? throw "null pointer dereference")._bw, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter })), go.Go.asInterface((@:checkr _cc ?? throw "null pointer dereference")._br, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader })));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7858"
        if (_t._maxFrameReadSize() != ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7859"
            (@:checkr _cc ?? throw "null pointer dereference")._fr.setMaxReadFrameSize(_t._maxFrameReadSize());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7861"
        if ((@:checkr _t ?? throw "null pointer dereference").countError != null) {
            (@:checkr (@:checkr _cc ?? throw "null pointer dereference")._fr ?? throw "null pointer dereference")._countError = (@:checkr _t ?? throw "null pointer dereference").countError;
        };
        var _maxHeaderTableSize = (_t._maxDecoderHeaderTableSize() : go.GoUInt32);
        (@:checkr (@:checkr _cc ?? throw "null pointer dereference")._fr ?? throw "null pointer dereference").readMetaHeaders = _internal.golangdotorg.x.net.http2.hpack.Hpack_newdecoder.newDecoder(_maxHeaderTableSize, null);
        (@:checkr (@:checkr _cc ?? throw "null pointer dereference")._fr ?? throw "null pointer dereference").maxHeaderListSize = _t._maxHeaderListSize();
        (@:checkr _cc ?? throw "null pointer dereference")._henc = _internal.golangdotorg.x.net.http2.hpack.Hpack_newencoder.newEncoder(go.Go.asInterface((go.Go.setRef((@:checkr _cc ?? throw "null pointer dereference")._hbuf, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer })));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7869"
        (@:checkr _cc ?? throw "null pointer dereference")._henc.setMaxDynamicTableSizeLimit(_t._maxEncoderHeaderTableSize());
        (@:checkr _cc ?? throw "null pointer dereference")._peerMaxHeaderTableSize = (4096u32 : go.GoUInt32);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7872"
        if ((@:checkr _t ?? throw "null pointer dereference").allowHTTP) {
            (@:checkr _cc ?? throw "null pointer dereference")._nextStreamID = (3u32 : go.GoUInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7876"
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
            }, _cs = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                var _state = (_cs.connectionState()?.__copy__() : go._internal.crypto.tls.Tls_connectionstate.ConnectionState);
                (@:checkr _cc ?? throw "null pointer dereference")._tlsState = (go.Go.setRef(_state, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_connectionstatedotconnectionstate.__type__godot_internaldotcryptodottlsdotTls_connectionstatedotConnectionState })) : go.Ref<go._internal.crypto.tls.Tls_connectionstate.ConnectionState>);
            };
        };
        var _initialSettings = (new go.Slice<go._internal.net.http.Http_t_http2setting.T_http2Setting>(2, 2, ...[({ iD : (2 : go._internal.net.http.Http_t_http2settingid.T_http2SettingID), val : (0u32 : go.GoUInt32) } : go._internal.net.http.Http_t_http2setting.T_http2Setting), ({ iD : (4 : go._internal.net.http.Http_t_http2settingid.T_http2SettingID), val : (4194304u32 : go.GoUInt32) } : go._internal.net.http.Http_t_http2setting.T_http2Setting)].concat([for (i in 2 ... (2 > 2 ? 2 : 2 : go.GoInt).toBasic()) ({} : go._internal.net.http.Http_t_http2setting.T_http2Setting)])) : go.Slice<go._internal.net.http.Http_t_http2setting.T_http2Setting>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7885"
        {
            var _max = (_t._maxFrameReadSize() : go.GoUInt32);
            if (_max != ((0u32 : go.GoUInt32))) {
                _initialSettings = (_initialSettings.__append__(({ iD : (5 : go._internal.net.http.Http_t_http2settingid.T_http2SettingID), val : _max } : go._internal.net.http.Http_t_http2setting.T_http2Setting)) : go.Slice<go._internal.net.http.Http_t_http2setting.T_http2Setting>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7888"
        {
            var _max = (_t._maxHeaderListSize() : go.GoUInt32);
            if (_max != ((0u32 : go.GoUInt32))) {
                _initialSettings = (_initialSettings.__append__(({ iD : (6 : go._internal.net.http.Http_t_http2settingid.T_http2SettingID), val : _max } : go._internal.net.http.Http_t_http2setting.T_http2Setting)) : go.Slice<go._internal.net.http.Http_t_http2setting.T_http2Setting>);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7891"
        if (_maxHeaderTableSize != ((4096u32 : go.GoUInt32))) {
            _initialSettings = (_initialSettings.__append__(({ iD : (1 : go._internal.net.http.Http_t_http2settingid.T_http2SettingID), val : _maxHeaderTableSize } : go._internal.net.http.Http_t_http2setting.T_http2Setting)) : go.Slice<go._internal.net.http.Http_t_http2setting.T_http2Setting>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7895"
        (@:checkr _cc ?? throw "null pointer dereference")._bw.write(go._internal.net.http.Http__http2clientpreface._http2clientPreface);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7896"
        (@:checkr _cc ?? throw "null pointer dereference")._fr.writeSettings(...(_initialSettings : Array<go._internal.net.http.Http_t_http2setting.T_http2Setting>));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7897"
        (@:checkr _cc ?? throw "null pointer dereference")._fr.writeWindowUpdate((0u32 : go.GoUInt32), (1073741824u32 : go.GoUInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7898"
        (@:checkr _cc ?? throw "null pointer dereference")._inflow._init((1073807359 : go.GoInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7899"
        (@:checkr _cc ?? throw "null pointer dereference")._bw.flush();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7900"
        if ((@:checkr _cc ?? throw "null pointer dereference")._werr != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7901"
            _cc.close();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7902"
            return { _0 : null, _1 : (@:checkr _cc ?? throw "null pointer dereference")._werr };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7905"
        {
            {};
            go.Go.routine(() -> _cc._readLoop());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7906"
        return { _0 : _cc, _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function newClientConn( _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>, _c:go._internal.net.Net_conn.Conn):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; } {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7819"
        return _t._newClientConn(_c, _t._disableKeepAlives());
    }
    @:keep
    @:tdfield
    static public function _maxEncoderHeaderTableSize( _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>):go.GoUInt32 {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7812"
        {
            var _v = ((@:checkr _t ?? throw "null pointer dereference").maxEncoderHeaderTableSize : go.GoUInt32);
            if ((_v > (0u32 : go.GoUInt32) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7813"
                return _v;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7815"
        return (4096u32 : go.GoUInt32);
    }
    @:keep
    @:tdfield
    static public function _maxDecoderHeaderTableSize( _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>):go.GoUInt32 {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7805"
        {
            var _v = ((@:checkr _t ?? throw "null pointer dereference").maxDecoderHeaderTableSize : go.GoUInt32);
            if ((_v > (0u32 : go.GoUInt32) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7806"
                return _v;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7808"
        return (4096u32 : go.GoUInt32);
    }
    @:keep
    @:tdfield
    static public function _expectContinueTimeout( _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>):go._internal.time.Time_duration.Duration {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7798"
        if (({
            final value = (@:checkr _t ?? throw "null pointer dereference")._t1;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7799"
            return (0i64 : go._internal.time.Time_duration.Duration);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7801"
        return (@:checkr (@:checkr _t ?? throw "null pointer dereference")._t1 ?? throw "null pointer dereference").expectContinueTimeout;
    }
    @:keep
    @:tdfield
    static public function _disableKeepAlives( _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>):Bool {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7794"
        return (({
            final value = (@:checkr _t ?? throw "null pointer dereference")._t1;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && (@:checkr (@:checkr _t ?? throw "null pointer dereference")._t1 ?? throw "null pointer dereference").disableKeepAlives : Bool);
    }
    @:keep
    @:tdfield
    static public function _dialTLS( _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>, _ctx:go._internal.context.Context_context.Context, _network:go.GoString, _addr:go.GoString, _tlsCfg:go.Ref<go._internal.crypto.tls.Tls_config.Config>):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Error; } {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7771"
        if ((@:checkr _t ?? throw "null pointer dereference").dialTLSContext != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7772"
            return (@:checkr _t ?? throw "null pointer dereference").dialTLSContext(_ctx, _network?.__copy__(), _addr?.__copy__(), _tlsCfg);
        } else if ((@:checkr _t ?? throw "null pointer dereference").dialTLS != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7774"
            return (@:checkr _t ?? throw "null pointer dereference").dialTLS(_network?.__copy__(), _addr?.__copy__(), _tlsCfg);
        };
        var __tmp__ = _t._dialTLSWithContext(_ctx, _network?.__copy__(), _addr?.__copy__(), _tlsCfg), _tlsCn:go.Ref<go._internal.crypto.tls.Tls_conn.Conn> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7778"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7779"
            return { _0 : (null : go._internal.net.Net_conn.Conn), _1 : _err };
        };
        var _state = (_tlsCn.connectionState()?.__copy__() : go._internal.crypto.tls.Tls_connectionstate.ConnectionState);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7782"
        {
            var _p = (_state.negotiatedProtocol?.__copy__() : go.GoString);
            if (_p != (("h2" : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7783"
                return { _0 : (null : go._internal.net.Net_conn.Conn), _1 : go._internal.fmt.Fmt_errorf.errorf(("http2: unexpected ALPN protocol %q; want %q" : go.GoString), new go.AnyInterface(_p, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(("h2" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7785"
        if (!_state.negotiatedProtocolIsMutual) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7786"
            return { _0 : (null : go._internal.net.Net_conn.Conn), _1 : go._internal.errors.Errors_new_.new_(("http2: could not negotiate protocol mutually" : go.GoString)) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7788"
        return { _0 : go.Go.asInterface(_tlsCn, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_conndotconn.__type__godot_internaldotcryptodottlsdotTls_conndotConn })), _1 : (null : go.Error) };
    }
    @:keep
    @:tdfield
    static public function _newTLSConfig( _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>, _host:go.GoString):go.Ref<go._internal.crypto.tls.Tls_config.Config> {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = _t;
        var _cfg = (go.Go.setRef(({} : go._internal.crypto.tls.Tls_config.Config), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_configdotconfig.__type__godot_internaldotcryptodottlsdotTls_configdotConfig })) : go.Ref<go._internal.crypto.tls.Tls_config.Config>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7758"
        if (({
            final value = (@:checkr _t ?? throw "null pointer dereference").tLSClientConfig;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            {
                var __tmp__ = ((@:checkr _t ?? throw "null pointer dereference").tLSClientConfig.clone() : go._internal.crypto.tls.Tls_config.Config)?.__copy__();
                var x = (_cfg : go._internal.crypto.tls.Tls_config.Config);
                x.rand = __tmp__?.rand;
                x.time = __tmp__?.time;
                x.certificates = __tmp__?.certificates;
                x.nameToCertificate = __tmp__?.nameToCertificate;
                x.getCertificate = __tmp__?.getCertificate;
                x.getClientCertificate = __tmp__?.getClientCertificate;
                x.getConfigForClient = __tmp__?.getConfigForClient;
                x.verifyPeerCertificate = __tmp__?.verifyPeerCertificate;
                x.verifyConnection = __tmp__?.verifyConnection;
                x.rootCAs = __tmp__?.rootCAs;
                x.nextProtos = __tmp__?.nextProtos;
                x.serverName = __tmp__?.serverName;
                x.clientAuth = __tmp__?.clientAuth;
                x.clientCAs = __tmp__?.clientCAs;
                x.insecureSkipVerify = __tmp__?.insecureSkipVerify;
                x.cipherSuites = __tmp__?.cipherSuites;
                x.preferServerCipherSuites = __tmp__?.preferServerCipherSuites;
                x.sessionTicketsDisabled = __tmp__?.sessionTicketsDisabled;
                x.sessionTicketKey = __tmp__?.sessionTicketKey;
                x.clientSessionCache = __tmp__?.clientSessionCache;
                x.unwrapSession = __tmp__?.unwrapSession;
                x.wrapSession = __tmp__?.wrapSession;
                x.minVersion = __tmp__?.minVersion;
                x.maxVersion = __tmp__?.maxVersion;
                x.curvePreferences = __tmp__?.curvePreferences;
                x.dynamicRecordSizingDisabled = __tmp__?.dynamicRecordSizingDisabled;
                x.renegotiation = __tmp__?.renegotiation;
                x.keyLogWriter = __tmp__?.keyLogWriter;
                x._mutex = __tmp__?._mutex;
                x._sessionTicketKeys = __tmp__?._sessionTicketKeys;
                x._autoSessionTicketKeys = __tmp__?._autoSessionTicketKeys;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7761"
        if (!go._internal.net.http.Http__http2strslicecontains._http2strSliceContains((@:checkr _cfg ?? throw "null pointer dereference").nextProtos, ("h2" : go.GoString))) {
            (@:checkr _cfg ?? throw "null pointer dereference").nextProtos = ((new go.Slice<go.GoString>(1, 1, ...[("h2" : go.GoString)]).__setString__() : go.Slice<go.GoString>).__append__(...((@:checkr _cfg ?? throw "null pointer dereference").nextProtos : Array<go.GoString>)) : go.Slice<go.GoString>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7764"
        if ((@:checkr _cfg ?? throw "null pointer dereference").serverName == ((go.Go.str() : go.GoString))) {
            (@:checkr _cfg ?? throw "null pointer dereference").serverName = _host?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7767"
        return _cfg;
    }
    @:keep
    @:tdfield
    static public function _dialClientConn( _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>, _ctx:go._internal.context.Context_context.Context, _addr:go.GoString, _singleUse:Bool):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; } {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = _t;
        var __tmp__ = go._internal.net.Net_splithostport.splitHostPort(_addr?.__copy__()), _host:go.GoString = __tmp__._0, __12:go.GoString = __tmp__._1, _err:go.Error = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7746"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7747"
            return { _0 : null, _1 : _err };
        };
        var __tmp__ = _t._dialTLS(_ctx, ("tcp" : go.GoString), _addr?.__copy__(), _t._newTLSConfig(_host?.__copy__())), _tconn:go._internal.net.Net_conn.Conn = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7750"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7751"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7753"
        return _t._newClientConn(_tconn, _singleUse);
    }
    @:keep
    @:tdfield
    static public function closeIdleConnections( _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>):Void {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7683"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = _t._connPool();
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconnpooldott_http2clientconnpool.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconnpooldotT_http2ClientConnPool)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconnpoolidlecloserdott_http2clientconnpoolidlecloser.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconnpoolidlecloserdotT_http2clientConnPoolIdleCloser) : go._internal.net.http.Http_t_http2clientconnpoolidlecloser.T_http2clientConnPoolIdleCloser), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.net.http.Http_t_http2clientconnpoolidlecloser.T_http2clientConnPoolIdleCloser), _1 : false };
            }, _cp = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7684"
                _cp._closeIdleConnections();
            };
        };
    }
    @:keep
    @:tdfield
    static public function roundTripOpt( _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>, _req:go.Ref<go._internal.net.http.Http_request.Request>, _opt:go._internal.net.http.Http_t_http2roundtripopt.T_http2RoundTripOpt):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7635"
        if (!((((@:checkr (@:checkr _req ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").scheme == ("https" : go.GoString)) || ((((@:checkr (@:checkr _req ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").scheme == ("http" : go.GoString)) && (@:checkr _t ?? throw "null pointer dereference").allowHTTP : Bool)) : Bool))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7636"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("http2: unsupported scheme" : go.GoString)) };
        };
        var _addr = (go._internal.net.http.Http__http2authorityaddr._http2authorityAddr((@:checkr (@:checkr _req ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").scheme?.__copy__(), (@:checkr (@:checkr _req ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").host?.__copy__())?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7640"
        {
            var _retry = (0 : go.GoInt);
            while (true) {
                var __tmp__ = _t._connPool().getClientConn(_req, _addr.__copy__()), _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = __tmp__._0, _err:go.Error = __tmp__._1;
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7642"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7643"
                    _t._vlogf(("http2: Transport failed to get client conn for %s: %v" : go.GoString), new go.AnyInterface(_addr, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), ({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7644"
                    return { _0 : null, _1 : _err };
                };
var _reused = (!go._internal.sync.atomic_.Atomic__compareandswapuint32.compareAndSwapUint32(go.Go.pointer((@:checkr _cc ?? throw "null pointer dereference")._reused), (0u32 : go.GoUInt32), (1u32 : go.GoUInt32)) : Bool);
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7647"
                go._internal.net.http.Http__http2tracegotconn._http2traceGotConn(_req, _cc, _reused);
var __tmp__ = _cc.roundTrip(_req), _res:go.Ref<go._internal.net.http.Http_response.Response> = __tmp__._0, _err:go.Error = __tmp__._1;
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7649"
                if (((_err != null) && (_retry <= (6 : go.GoInt) : Bool) : Bool)) {
                    var _roundTripErr = (_err : go.Error);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7651"
                    {
                        {
                            var __tmp__ = go._internal.net.http.Http__http2shouldretryrequest._http2shouldRetryRequest(_req, _err);
                            _req = @:tmpset0 __tmp__._0;
                            _err = @:tmpset0 __tmp__._1;
                        };
                        if (_err == null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7653"
                            if (_retry == ((0 : go.GoInt))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7654"
                                _t._vlogf(("RoundTrip retrying after failure: %v" : go.GoString), ({
                                    final __t__ = _roundTripErr;
                                    if (__t__ == null) {
                                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                    } else {
                                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                                    };
                                }));
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7655"
                                {
                                    _retry++;
                                    continue;
                                };
                            };
                            var _backoff = (((1u32 : go.GoUInt) << (((_retry : go.GoUInt) - (1u32 : go.GoUInt) : go.GoUInt)) : go.GoUInt) : go.GoFloat64);
                            _backoff = (_backoff + ((_backoff * (((0.1 : go.GoFloat64) * go._internal.math.rand.Rand_float64.float64() : go.GoFloat64)) : go.GoFloat64)) : go.GoFloat64);
                            var _d = ((1000000000i64 : go._internal.time.Time_duration.Duration) * (_backoff : go._internal.time.Time_duration.Duration) : go._internal.time.Time_duration.Duration);
                            var _timer = go._internal.net.http.Http__http2backoffnewtimer._http2backoffNewTimer(_d);
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7661"
                            {
                                var __select__ = true;
                                var __c__0 = null;
var __c__1 = null;
                                while (__select__) {
                                    if ({
                                        if (__c__0 == null) {
                                            __c__0 = (@:checkr _timer ?? throw "null pointer dereference").c;
                                        };
                                        __c__0 != null && __c__0.__isGet__(true);
                                    }) {
                                        __select__ = false;
                                        {
                                            __c__0.__get__();
                                            {
                                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7663"
                                                _t._vlogf(("RoundTrip retrying after failure: %v" : go.GoString), ({
                                                    final __t__ = _roundTripErr;
                                                    if (__t__ == null) {
                                                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                                    } else {
                                                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                                                    };
                                                }));
                                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7664"
                                                continue;
                                            };
                                        };
                                    } else if ({
                                        if (__c__1 == null) {
                                            __c__1 = _req.context().done();
                                        };
                                        __c__1 != null && __c__1.__isGet__(true);
                                    }) {
                                        __select__ = false;
                                        {
                                            __c__1.__get__();
                                            {
                                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7666"
                                                _timer.stop();
                                                _err = _req.context().err();
                                            };
                                        };
                                    };
                                    #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                                    go._internal.internal.Async.tick();
                                };
                                __c__0.__reset__();
__c__1.__reset__();
                            };
                        };
                    };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7671"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7672"
                    _t._vlogf(("RoundTrip failure: %v" : go.GoString), ({
                        final __t__ = _err;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7673"
                    return { _0 : null, _1 : _err };
                };
//"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7675"
                return { _0 : _res, _1 : (null : go.Error) };
                _retry++;
            };
        };
    }
    @:keep
    @:tdfield
    static public function roundTrip( _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>, _req:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7597"
        return _t.roundTripOpt(_req, (new go._internal.net.http.Http_t_http2roundtripopt.T_http2RoundTripOpt() : go._internal.net.http.Http_t_http2roundtripopt.T_http2RoundTripOpt));
    }
    @:keep
    @:tdfield
    static public function _initConnPool( _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>):Void {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7365"
        if ((@:checkr _t ?? throw "null pointer dereference").connPool != null) {
            (@:checkr _t ?? throw "null pointer dereference")._connPoolOrDef = (@:checkr _t ?? throw "null pointer dereference").connPool;
        } else {
            (@:checkr _t ?? throw "null pointer dereference")._connPoolOrDef = go.Go.asInterface((go.Go.setRef(({ _t : _t } : go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconnpooldott_http2clientconnpool.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconnpooldotT_http2clientConnPool })) : go.Ref<go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2clientconnpooldott_http2clientconnpool.__type__godot_internaldotnetdothttpdotHttp_t_http2clientconnpooldotT_http2clientConnPool }));
        };
    }
    @:keep
    @:tdfield
    static public function _connPool( _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>):go._internal.net.http.Http_t_http2clientconnpool.T_http2ClientConnPool {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7360"
        (@:checkr _t ?? throw "null pointer dereference")._connPoolOnce.do_(_t._initConnPool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7361"
        return (@:checkr _t ?? throw "null pointer dereference")._connPoolOrDef;
    }
    @:keep
    @:tdfield
    static public function _pingTimeout( _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>):go._internal.time.Time_duration.Duration {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7293"
        if ((@:checkr _t ?? throw "null pointer dereference").pingTimeout == ((0i64 : go._internal.time.Time_duration.Duration))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7294"
            return (15000000000i64 : go._internal.time.Time_duration.Duration);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7296"
        return (@:checkr _t ?? throw "null pointer dereference").pingTimeout;
    }
    @:keep
    @:tdfield
    static public function _disableCompression( _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>):Bool {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7289"
        return ((@:checkr _t ?? throw "null pointer dereference").disableCompression || ((({
            final value = (@:checkr _t ?? throw "null pointer dereference")._t1;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && (@:checkr (@:checkr _t ?? throw "null pointer dereference")._t1 ?? throw "null pointer dereference").disableCompression : Bool)) : Bool);
    }
    @:keep
    @:tdfield
    static public function _maxFrameReadSize( _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>):go.GoUInt32 {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7276"
        if ((@:checkr _t ?? throw "null pointer dereference").maxReadFrameSize == ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7277"
            return (0u32 : go.GoUInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7279"
        if (((@:checkr _t ?? throw "null pointer dereference").maxReadFrameSize < (16384u32 : go.GoUInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7280"
            return (16384u32 : go.GoUInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7282"
        if (((@:checkr _t ?? throw "null pointer dereference").maxReadFrameSize > (16777215u32 : go.GoUInt32) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7283"
            return (16777215u32 : go.GoUInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7285"
        return (@:checkr _t ?? throw "null pointer dereference").maxReadFrameSize;
    }
    @:keep
    @:tdfield
    static public function _maxHeaderListSize( _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>):go.GoUInt32 {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7266"
        if ((@:checkr _t ?? throw "null pointer dereference").maxHeaderListSize == ((0u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7267"
            return (10485760u32 : go.GoUInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7269"
        if ((@:checkr _t ?? throw "null pointer dereference").maxHeaderListSize == ((-1u32 : go.GoUInt32))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7270"
            return (0u32 : go.GoUInt32);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L7272"
        return (@:checkr _t ?? throw "null pointer dereference").maxHeaderListSize;
    }
    @:keep
    @:tdfield
    static public function _dialTLSWithContext( _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>, _ctx:go._internal.context.Context_context.Context, _network:go.GoString, _addr:go.GoString, _cfg:go.Ref<go._internal.crypto.tls.Tls_config.Config>):{ var _0 : go.Ref<go._internal.crypto.tls.Tls_conn.Conn>; var _1 : go.Error; } {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport> = _t;
        var _dialer = (go.Go.setRef(({ config : _cfg } : go._internal.crypto.tls.Tls_dialer.Dialer), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_dialerdotdialer.__type__godot_internaldotcryptodottlsdotTls_dialerdotDialer })) : go.Ref<go._internal.crypto.tls.Tls_dialer.Dialer>);
        var __tmp__ = _dialer.dialContext(_ctx, _network?.__copy__(), _addr?.__copy__()), _cn:go._internal.net.Net_conn.Conn = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3085"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3086"
            return { _0 : null, _1 : _err };
        };
        var _tlsCn = (go.Go.typeAssert(({
            final __t__ = _cn;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodottlsdottls_conndotconn.__type__godot_internaldotcryptodottlsdotTls_conndotConn })) : go.Ref<go._internal.crypto.tls.Tls_conn.Conn>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3089"
        return { _0 : _tlsCn, _1 : (null : go.Error) };
    }
}
