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
@:keep @:allow(go._internal.net.http.Http.T_response_asInterface) class T_response_static_extension {
    @:keep
    @:tdfield
    static public function closeNotify( _w:go.Ref<go._internal.net.http.Http_t_response.T_response>):go.Chan<Bool> {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_response.T_response> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2095"
        if ((@:checkr _w ?? throw "null pointer dereference")._handlerDone.load()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2096"
            throw new go.AnyInterface(("net/http: CloseNotify called after ServeHTTP finished" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2098"
        return (@:checkr _w ?? throw "null pointer dereference")._closeNotifyCh;
    }
    @:keep
    @:tdfield
    static public function hijack( _w:go.Ref<go._internal.net.http.Http_t_response.T_response>):{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Ref<go._internal.bufio.Bufio_readwriter.ReadWriter>; var _2 : go.Error; } {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_response.T_response> = _w;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _rwc = (null : go._internal.net.Net_conn.Conn), _buf = (null : go.Ref<go._internal.bufio.Bufio_readwriter.ReadWriter>), _err = (null : go.Error);
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2073"
            if ((@:checkr _w ?? throw "null pointer dereference")._handlerDone.load()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2074"
                throw new go.AnyInterface(("net/http: Hijack called after ServeHTTP finished" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2076"
            if ((@:checkr _w ?? throw "null pointer dereference")._wroteHeader) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2077"
                (@:checkr _w ?? throw "null pointer dereference")._cw._flush();
            };
            var _c = (@:checkr _w ?? throw "null pointer dereference")._conn;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2081"
            (@:checkr _c ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _c ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            {
                var __tmp__ = _c._hijackLocked();
                _rwc = @:tmpset0 __tmp__._0;
                _buf = @:tmpset0 __tmp__._1;
                _err = @:tmpset0 __tmp__._2;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2087"
            if (_err == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2088"
                go._internal.net.http.Http__putbufiowriter._putBufioWriter((@:checkr _w ?? throw "null pointer dereference")._w);
                (@:checkr _w ?? throw "null pointer dereference")._w = null;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2091"
            {
                final __ret__:{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Ref<go._internal.bufio.Bufio_readwriter.ReadWriter>; var _2 : go.Error; } = {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go._internal.net.Net_conn.Conn; var _1 : go.Ref<go._internal.bufio.Bufio_readwriter.ReadWriter>; var _2 : go.Error; } = { _0 : _rwc, _1 : _buf, _2 : _err };
                    _rwc = __tmp__._0;
                    _buf = __tmp__._1;
                    _err = __tmp__._2;
                    __tmp__;
                };
                _rwc = __ret__._0;
                _buf = __ret__._1;
                _err = __ret__._2;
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
                return { _0 : _rwc, _1 : _buf, _2 : _err };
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
                return { _0 : _rwc, _1 : _buf, _2 : _err };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _sendExpectationFailed( _w:go.Ref<go._internal.net.http.Http_t_response.T_response>):Void {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_response.T_response> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2065"
        _w.header().set(("Connection" : go.GoString), ("close" : go.GoString));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2066"
        _w.writeHeader((417 : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2067"
        _w._finishRequest();
    }
    @:keep
    @:tdfield
    static public function flushError( _w:go.Ref<go._internal.net.http.Http_t_response.T_response>):go.Error {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_response.T_response> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1715"
        if (!(@:checkr _w ?? throw "null pointer dereference")._wroteHeader) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1716"
            _w.writeHeader((200 : go.GoInt));
        };
        var _err = ((@:checkr _w ?? throw "null pointer dereference")._w.flush() : go.Error);
        var _e2 = ((@:checkr _w ?? throw "null pointer dereference")._cw._flush() : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1720"
        if (_err == null) {
            _err = _e2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1723"
        return _err;
    }
    @:keep
    @:tdfield
    static public function flush( _w:go.Ref<go._internal.net.http.Http_t_response.T_response>):Void {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_response.T_response> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1711"
        _w.flushError();
    }
    @:keep
    @:tdfield
    static public function _closedRequestBodyEarly( _w:go.Ref<go._internal.net.http.Http_t_response.T_response>):Bool {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_response.T_response> = _w;
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = (@:checkr (@:checkr _w ?? throw "null pointer dereference")._req ?? throw "null pointer dereference").body;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_bodydott_body.__type__godot_internaldotnetdothttpdotHttp_t_bodydotT_body })) : go.Ref<go._internal.net.http.Http_t_body.T_body>), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go.Ref<go._internal.net.http.Http_t_body.T_body>), _1 : false };
        }, _body = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1707"
        return (_ok && _body._didEarlyClose() : Bool);
    }
    @:keep
    @:tdfield
    static public function _shouldReuseConnection( _w:go.Ref<go._internal.net.http.Http_t_response.T_response>):Bool {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_response.T_response> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1680"
        if ((@:checkr _w ?? throw "null pointer dereference")._closeAfterReply) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1684"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1687"
        if (((((@:checkr (@:checkr _w ?? throw "null pointer dereference")._req ?? throw "null pointer dereference").method != (("HEAD" : go.GoString)) && (@:checkr _w ?? throw "null pointer dereference")._contentLength != ((-1i64 : go.GoInt64)) : Bool) && _w._bodyAllowed() : Bool) && ((@:checkr _w ?? throw "null pointer dereference")._contentLength != (@:checkr _w ?? throw "null pointer dereference")._written) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1689"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1694"
        if ((@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._werr != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1695"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1698"
        if (_w._closedRequestBodyEarly()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1699"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1702"
        return true;
    }
    @:keep
    @:tdfield
    static public function _finishRequest( _w:go.Ref<go._internal.net.http.Http_t_response.T_response>):Void {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_response.T_response> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1655"
        (@:checkr _w ?? throw "null pointer dereference")._handlerDone.store(true);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1657"
        if (!(@:checkr _w ?? throw "null pointer dereference")._wroteHeader) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1658"
            _w.writeHeader((200 : go.GoInt));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1661"
        (@:checkr _w ?? throw "null pointer dereference")._w.flush();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1662"
        go._internal.net.http.Http__putbufiowriter._putBufioWriter((@:checkr _w ?? throw "null pointer dereference")._w);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1663"
        (@:checkr _w ?? throw "null pointer dereference")._cw._close();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1664"
        (@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._bufw.flush();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1666"
        (@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._r._abortPendingRead();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1670"
        (@:checkr _w ?? throw "null pointer dereference")._reqBody.close();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1672"
        if (({
            final value = (@:checkr (@:checkr _w ?? throw "null pointer dereference")._req ?? throw "null pointer dereference").multipartForm;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1673"
            (@:checkr (@:checkr _w ?? throw "null pointer dereference")._req ?? throw "null pointer dereference").multipartForm.removeAll();
        };
    }
    @:keep
    @:tdfield
    static public function _write( _w:go.Ref<go._internal.net.http.Http_t_response.T_response>, _lenData:go.GoInt, _dataB:go.Slice<go.GoUInt8>, _dataS:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_response.T_response> = _w;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1615"
        if ((@:checkr _w ?? throw "null pointer dereference")._conn._hijacked()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1616"
            if ((_lenData > (0 : go.GoInt) : Bool)) {
                var _caller = (go._internal.net.http.Http__relevantcaller._relevantCaller()?.__copy__() : go._internal.runtime.Runtime_frame.Frame);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1618"
                (@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._server._logf(("http: response.Write on hijacked connection from %s (%s:%d)" : go.GoString), new go.AnyInterface(_caller.function_, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(go._internal.path.Path_base.base(_caller.file?.__copy__()), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_caller.line, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1620"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.net.http.Http_errhijacked.errHijacked };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1623"
        if ((@:checkr _w ?? throw "null pointer dereference")._canWriteContinue.load()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1628"
            (@:checkr _w ?? throw "null pointer dereference")._writeContinueMu.lock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1629"
            (@:checkr _w ?? throw "null pointer dereference")._canWriteContinue.store(false);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1630"
            (@:checkr _w ?? throw "null pointer dereference")._writeContinueMu.unlock();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1633"
        if (!(@:checkr _w ?? throw "null pointer dereference")._wroteHeader) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1634"
            _w.writeHeader((200 : go.GoInt));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1636"
        if (_lenData == ((0 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1637"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : (null : go.Error) };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1639"
        if (!_w._bodyAllowed()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1640"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.net.http.Http_errbodynotallowed.errBodyNotAllowed };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        (@:checkr _w ?? throw "null pointer dereference")._written = ((@:checkr _w ?? throw "null pointer dereference")._written + ((_lenData : go.GoInt64)) : go.GoInt64);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1644"
        if ((((@:checkr _w ?? throw "null pointer dereference")._contentLength != (-1i64 : go.GoInt64)) && ((@:checkr _w ?? throw "null pointer dereference")._written > (@:checkr _w ?? throw "null pointer dereference")._contentLength : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1645"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.net.http.Http_errcontentlength.errContentLength };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1647"
        if (_dataB != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1648"
            return (@:checkr _w ?? throw "null pointer dereference")._w.write(_dataB);
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1650"
            return (@:checkr _w ?? throw "null pointer dereference")._w.writeString(_dataS?.__copy__());
        };
    }
    @:keep
    @:tdfield
    static public function writeString( _w:go.Ref<go._internal.net.http.Http_t_response.T_response>, _data:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_response.T_response> = _w;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1610"
        return _w._write((_data.length), (null : go.Slice<go.GoUInt8>), _data?.__copy__());
    }
    @:keep
    @:tdfield
    static public function write( _w:go.Ref<go._internal.net.http.Http_t_response.T_response>, _data:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_response.T_response> = _w;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1606"
        return _w._write((_data.length), _data, (go.Go.str() : go.GoString)?.__copy__());
    }
    @:keep
    @:tdfield
    static public function _bodyAllowed( _w:go.Ref<go._internal.net.http.Http_t_response.T_response>):Bool {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_response.T_response> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1565"
        if (!(@:checkr _w ?? throw "null pointer dereference")._wroteHeader) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1566"
            throw new go.AnyInterface((go.Go.str() : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1568"
        return go._internal.net.http.Http__bodyallowedforstatus._bodyAllowedForStatus((@:checkr _w ?? throw "null pointer dereference")._status);
    }
    @:keep
    @:tdfield
    static public function writeHeader( _w:go.Ref<go._internal.net.http.Http_t_response.T_response>, _code:go.GoInt):Void {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_response.T_response> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1145"
        if ((@:checkr _w ?? throw "null pointer dereference")._conn._hijacked()) {
            var _caller = (go._internal.net.http.Http__relevantcaller._relevantCaller()?.__copy__() : go._internal.runtime.Runtime_frame.Frame);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1147"
            (@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._server._logf(("http: response.WriteHeader on hijacked connection from %s (%s:%d)" : go.GoString), new go.AnyInterface(_caller.function_, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(go._internal.path.Path_base.base(_caller.file?.__copy__()), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_caller.line, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1148"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1150"
        if ((@:checkr _w ?? throw "null pointer dereference")._wroteHeader) {
            var _caller = (go._internal.net.http.Http__relevantcaller._relevantCaller()?.__copy__() : go._internal.runtime.Runtime_frame.Frame);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1152"
            (@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._server._logf(("http: superfluous response.WriteHeader call from %s (%s:%d)" : go.GoString), new go.AnyInterface(_caller.function_, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(go._internal.path.Path_base.base(_caller.file?.__copy__()), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))), new go.AnyInterface(_caller.line, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1153"
            return;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1155"
        go._internal.net.http.Http__checkwriteheadercode._checkWriteHeaderCode(_code);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1161"
        if ((((_code >= (100 : go.GoInt) : Bool) && (_code <= (199 : go.GoInt) : Bool) : Bool) && (_code != (101 : go.GoInt)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1163"
            if (((_code == (100 : go.GoInt)) && (@:checkr _w ?? throw "null pointer dereference")._canWriteContinue.load() : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1164"
                (@:checkr _w ?? throw "null pointer dereference")._writeContinueMu.lock();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1165"
                (@:checkr _w ?? throw "null pointer dereference")._canWriteContinue.store(false);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1166"
                (@:checkr _w ?? throw "null pointer dereference")._writeContinueMu.unlock();
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1169"
            go._internal.net.http.Http__writestatusline._writeStatusLine((@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._bufw, (@:checkr _w ?? throw "null pointer dereference")._req.protoAtLeast((1 : go.GoInt), (1 : go.GoInt)), _code, ((@:checkr _w ?? throw "null pointer dereference")._statusBuf.__slice__(0) : go.Slice<go.GoUInt8>));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1172"
            (@:checkr _w ?? throw "null pointer dereference")._handlerHeader.writeSubset(go.Go.asInterface((@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._bufw, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter })), go._internal.net.http.Http__excludedheadersnobody._excludedHeadersNoBody);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1173"
            (@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._bufw.write(go._internal.net.http.Http__crlf._crlf);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1174"
            (@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._bufw.flush();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1176"
            return;
        };
        (@:checkr _w ?? throw "null pointer dereference")._wroteHeader = true;
        (@:checkr _w ?? throw "null pointer dereference")._status = _code;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1182"
        if (((@:checkr _w ?? throw "null pointer dereference")._calledHeader && ((@:checkr _w ?? throw "null pointer dereference")._cw._header == null) : Bool)) {
            (@:checkr _w ?? throw "null pointer dereference")._cw._header = (@:checkr _w ?? throw "null pointer dereference")._handlerHeader.clone();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1186"
        {
            var _cl = ((@:checkr _w ?? throw "null pointer dereference")._handlerHeader._get(("Content-Length" : go.GoString))?.__copy__() : go.GoString);
            if (_cl != ((go.Go.str() : go.GoString))) {
                var __tmp__ = go._internal.strconv.Strconv_parseint.parseInt(_cl?.__copy__(), (10 : go.GoInt), (64 : go.GoInt)), _v:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1188"
                if (((_err == null) && (_v >= (0i64 : go.GoInt64) : Bool) : Bool)) {
                    (@:checkr _w ?? throw "null pointer dereference")._contentLength = _v;
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1191"
                    (@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._server._logf(("http: invalid Content-Length of %q" : go.GoString), new go.AnyInterface(_cl, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1192"
                    (@:checkr _w ?? throw "null pointer dereference")._handlerHeader.del(("Content-Length" : go.GoString));
                };
            };
        };
    }
    @:keep
    @:tdfield
    static public function header( _w:go.Ref<go._internal.net.http.Http_t_response.T_response>):go._internal.net.http.Http_header.Header {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_response.T_response> = _w;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1088"
        if ((((@:checkr _w ?? throw "null pointer dereference")._cw._header == null && (@:checkr _w ?? throw "null pointer dereference")._wroteHeader : Bool) && !(@:checkr _w ?? throw "null pointer dereference")._cw._wroteHeader : Bool)) {
            (@:checkr _w ?? throw "null pointer dereference")._cw._header = (@:checkr _w ?? throw "null pointer dereference")._handlerHeader.clone();
        };
        (@:checkr _w ?? throw "null pointer dereference")._calledHeader = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L1095"
        return (@:checkr _w ?? throw "null pointer dereference")._handlerHeader;
    }
    @:keep
    @:tdfield
    static public function readFrom( _w:go.Ref<go._internal.net.http.Http_t_response.T_response>, _src:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_response.T_response> = _w;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _n = (0 : go.GoInt64), _err = (null : go.Error);
        try {
            var _bufp = (go.Go.typeAssert(go._internal.net.http.Http__copybufpool._copyBufPool.get(), go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })) : go.Ref<go.Slice<go.GoUInt8>>);
            var _buf = (_bufp : go.Slice<go.GoUInt8>);
            {
                var _a0 = _bufp;
                final __f__ = go._internal.net.http.Http__copybufpool._copyBufPool.put;
                __deferstack__.unshift({ ran : false, f : () -> __f__(new go.AnyInterface(_a0, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) })))) });
            };
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = (@:checkr (@:checkr _w ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._rwc;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotnetdotnet_conndotconn.__type__godot_internaldotnetdotNet_conndotConn)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), _internal.gotype.Gotype___type__godot_internaldotiodotio_readerfromdotreaderfrom.__type__godot_internaldotiodotIo_readerfromdotReaderFrom) : go._internal.io.Io_readerfrom.ReaderFrom), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go._internal.io.Io_readerfrom.ReaderFrom), _1 : false };
            }, _rf = __tmp__._0, _ok = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L587"
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L588"
                {
                    final __ret__:{ var _0 : go.GoInt64; var _1 : go.Error; } = ({
                        @:explicitConversion final __tmp__ = go._internal.io.Io_copybuffer.copyBuffer(go.Go.asInterface((new go._internal.net.http.Http_t_writeronly.T_writerOnly(go.Go.asInterface(_w, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_responsedott_response.__type__godot_internaldotnetdothttpdotHttp_t_responsedotT_response }))) : go._internal.net.http.Http_t_writeronly.T_writerOnly), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_writeronlydott_writeronly.__type__godot_internaldotnetdothttpdotHttp_t_writeronlydotT_writerOnly), _src, _buf);
                        { _0 : __tmp__._0, _1 : __tmp__._1 };
                    });
                    _n = __ret__._0;
                    _err = __ret__._1;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L595"
            if (!(@:checkr _w ?? throw "null pointer dereference")._cw._wroteHeader) {
                var __tmp__ = go._internal.io.Io_copybuffer.copyBuffer(go.Go.asInterface((new go._internal.net.http.Http_t_writeronly.T_writerOnly(go.Go.asInterface(_w, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_responsedott_response.__type__godot_internaldotnetdothttpdotHttp_t_responsedotT_response }))) : go._internal.net.http.Http_t_writeronly.T_writerOnly), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_writeronlydott_writeronly.__type__godot_internaldotnetdothttpdotHttp_t_writeronlydotT_writerOnly), go._internal.io.Io_limitreader.limitReader(_src, (512i64 : go.GoInt64)), _buf), _n0:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                _n = (_n + (_n0) : go.GoInt64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L598"
                if (((_err != null) || (_n0 < (512i64 : go.GoInt64) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L599"
                    {
                        final __ret__:{ var _0 : go.GoInt64; var _1 : go.Error; } = {
                            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                            _n = __tmp__._0;
                            _err = __tmp__._1;
                            __tmp__;
                        };
                        _n = __ret__._0;
                        _err = __ret__._1;
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return __ret__;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L603"
            (@:checkr _w ?? throw "null pointer dereference")._w.flush();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L604"
            (@:checkr _w ?? throw "null pointer dereference")._cw._flush();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L607"
            if ((!(@:checkr _w ?? throw "null pointer dereference")._cw._chunking && _w._bodyAllowed() : Bool)) {
                var __tmp__ = _rf.readFrom(_src), _n0:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                _n = (_n + (_n0) : go.GoInt64);
                (@:checkr _w ?? throw "null pointer dereference")._written = ((@:checkr _w ?? throw "null pointer dereference")._written + (_n0) : go.GoInt64);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L611"
                {
                    final __ret__:{ var _0 : go.GoInt64; var _1 : go.Error; } = {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                        _n = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                    _n = __ret__._0;
                    _err = __ret__._1;
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            var __tmp__ = go._internal.io.Io_copybuffer.copyBuffer(go.Go.asInterface((new go._internal.net.http.Http_t_writeronly.T_writerOnly(go.Go.asInterface(_w, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_responsedott_response.__type__godot_internaldotnetdothttpdotHttp_t_responsedotT_response }))) : go._internal.net.http.Http_t_writeronly.T_writerOnly), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_writeronlydott_writeronly.__type__godot_internaldotnetdothttpdotHttp_t_writeronlydotT_writerOnly), _src, _buf), _n0:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
            _n = (_n + (_n0) : go.GoInt64);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L616"
            {
                final __ret__:{ var _0 : go.GoInt64; var _1 : go.Error; } = {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt64; var _1 : go.Error; } = { _0 : _n, _1 : _err };
                    _n = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
                _n = __ret__._0;
                _err = __ret__._1;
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
                return { _0 : _n, _1 : _err };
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
                return { _0 : _n, _1 : _err };
            };
        };
    }
    @:keep
    @:tdfield
    static public function _requestTooLarge( _w:go.Ref<go._internal.net.http.Http_t_response.T_response>):Void {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_response.T_response> = _w;
        (@:checkr _w ?? throw "null pointer dereference")._closeAfterReply = true;
        (@:checkr _w ?? throw "null pointer dereference")._requestBodyLimitHit = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L564"
        if (!(@:checkr _w ?? throw "null pointer dereference")._wroteHeader) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L565"
            _w.header().set(("Connection" : go.GoString), ("close" : go.GoString));
        };
    }
    @:keep
    @:tdfield
    static public function _declareTrailer( _w:go.Ref<go._internal.net.http.Http_t_response.T_response>, _k:go.GoString):Void {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_response.T_response> = _w;
        _k = go._internal.net.http.Http_canonicalheaderkey.canonicalHeaderKey(_k?.__copy__())?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L552"
        if (!_internal.golangdotorg.x.net.http.httpguts.Httpguts_validtrailerheader.validTrailerHeader(_k?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L554"
            return;
        };
        (@:checkr _w ?? throw "null pointer dereference")._trailers = ((@:checkr _w ?? throw "null pointer dereference")._trailers.__append__(_k?.__copy__()) : go.Slice<go.GoString>);
    }
    @:keep
    @:tdfield
    static public function _finalTrailers( _w:go.Ref<go._internal.net.http.Http_t_response.T_response>):go._internal.net.http.Http_header.Header {
        @:recv var _w:go.Ref<go._internal.net.http.Http_t_response.T_response> = _w;
        var _t:go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L528"
        if ((@:checkr _w ?? throw "null pointer dereference")._handlerHeader != null) for (_k => _vv in (@:checkr _w ?? throw "null pointer dereference")._handlerHeader) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L529"
            {
                var __tmp__ = go._internal.strings.Strings_cutprefix.cutPrefix(_k?.__copy__(), ("Trailer:" : go.GoString)), _kk:go.GoString = __tmp__._0, _found:Bool = __tmp__._1;
                if (_found) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L530"
                    if (_t == null) {
                        _t = (({
                            final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
                            x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
                            {};
                            x;
                        } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.http.Http_header.Header);
                    };
                    _t[_kk] = _vv;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L536"
        if ((@:checkr _w ?? throw "null pointer dereference")._trailers != null) for (__12 => _k in (@:checkr _w ?? throw "null pointer dereference")._trailers) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L537"
            if (_t == null) {
                _t = (({
                    final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
                    x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
                    {};
                    x;
                } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.http.Http_header.Header);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L540"
            if (((@:checkr _w ?? throw "null pointer dereference")._handlerHeader[_k] ?? (null : go.Slice<go.GoString>)) != null) for (__13 => _v in ((@:checkr _w ?? throw "null pointer dereference")._handlerHeader[_k] ?? (null : go.Slice<go.GoString>))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L541"
                _t.add(_k?.__copy__(), _v?.__copy__());
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L544"
        return _t;
    }
    @:keep
    @:tdfield
    static public function enableFullDuplex( _c:go.Ref<go._internal.net.http.Http_t_response.T_response>):go.Error {
        @:recv var _c:go.Ref<go._internal.net.http.Http_t_response.T_response> = _c;
        (@:checkr _c ?? throw "null pointer dereference")._fullDuplex = true;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L506"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function setWriteDeadline( _c:go.Ref<go._internal.net.http.Http_t_response.T_response>, _deadline:go._internal.time.Time_time.Time):go.Error {
        @:recv var _c:go.Ref<go._internal.net.http.Http_t_response.T_response> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L501"
        return (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._rwc.setWriteDeadline(_deadline?.__copy__());
    }
    @:keep
    @:tdfield
    static public function setReadDeadline( _c:go.Ref<go._internal.net.http.Http_t_response.T_response>, _deadline:go._internal.time.Time_time.Time):go.Error {
        @:recv var _c:go.Ref<go._internal.net.http.Http_t_response.T_response> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L497"
        return (@:checkr (@:checkr _c ?? throw "null pointer dereference")._conn ?? throw "null pointer dereference")._rwc.setReadDeadline(_deadline?.__copy__());
    }
}
