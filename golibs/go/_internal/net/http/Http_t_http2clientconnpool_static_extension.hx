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
@:keep class T_http2ClientConnPool_static_extension {
    @:interfacetypeffun
    static public function markDead(t:go._internal.net.http.Http_t_http2clientconnpool.T_http2ClientConnPool, _0:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Void t.markDead(_0);
    @:interfacetypeffun
    static public function getClientConn(t:go._internal.net.http.Http_t_http2clientconnpool.T_http2ClientConnPool, _req:go.Ref<go._internal.net.http.Http_request.Request>, _addr:go.GoString):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; } return t.getClientConn(_req, _addr);
}
@:keep @:allow(go._internal.net.http.Http.T_http2clientConnPool_asInterface) class T_http2clientConnPool_static_extension {
    @:keep
    @:tdfield
    static public function _closeIdleConnections( _p:go.Ref<go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool>):Void {
        @:recv var _p:go.Ref<go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool> = _p;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L970"
            (@:checkr _p ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _p ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L978"
            if ((@:checkr _p ?? throw "null pointer dereference")._conns != null) for (__12 => _vv in (@:checkr _p ?? throw "null pointer dereference")._conns) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L979"
                if (_vv != null) for (__13 => _cc in _vv) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L980"
                    _cc._closeIfIdle();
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
    static public function markDead( _p:go.Ref<go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool>, _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Void {
        @:recv var _p:go.Ref<go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool> = _p;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L952"
            (@:checkr _p ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _p ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L954"
            if (((@:checkr _p ?? throw "null pointer dereference")._keys[_cc] ?? (null : go.Slice<go.GoString>)) != null) for (__12 => _key in ((@:checkr _p ?? throw "null pointer dereference")._keys[_cc] ?? (null : go.Slice<go.GoString>))) {
                var __tmp__ = ((@:checkr _p ?? throw "null pointer dereference")._conns != null && (@:checkr _p ?? throw "null pointer dereference")._conns.__exists__(_key?.__copy__()) ? { _0 : (@:checkr _p ?? throw "null pointer dereference")._conns[_key?.__copy__()], _1 : true } : { _0 : (null : go.Slice<go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>>), _1 : false }), _vv:go.Slice<go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>> = __tmp__._0, _ok:Bool = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L956"
                if (!_ok) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L957"
                    continue;
                };
                var _newList = go._internal.net.http.Http__http2filteroutclientconn._http2filterOutClientConn(_vv, _cc);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L960"
                if (((_newList.length) > (0 : go.GoInt) : Bool)) {
                    (@:checkr _p ?? throw "null pointer dereference")._conns[_key] = _newList;
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L963"
                    if ((@:checkr _p ?? throw "null pointer dereference")._conns != null) (@:checkr _p ?? throw "null pointer dereference")._conns.__remove__(_key);
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L966"
            if ((@:checkr _p ?? throw "null pointer dereference")._keys != null) (@:checkr _p ?? throw "null pointer dereference")._keys.__remove__(_cc);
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
    static public function _addConnLocked( _p:go.Ref<go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool>, _key:go.GoString, _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>):Void {
        @:recv var _p:go.Ref<go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L936"
        if (((@:checkr _p ?? throw "null pointer dereference")._conns[_key] ?? (null : go.Slice<go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>>)) != null) for (__12 => _v in ((@:checkr _p ?? throw "null pointer dereference")._conns[_key] ?? (null : go.Slice<go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>>))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L937"
            if (_v == (_cc)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L938"
                return;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L941"
        if ((@:checkr _p ?? throw "null pointer dereference")._conns == null) {
            (@:checkr _p ?? throw "null pointer dereference")._conns = (({
                final x = new go.GoMap.GoStringMap<go.Slice<go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>>>();
                x.__defaultValue__ = () -> (null : go.Slice<go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>>);
                {};
                x;
            } : go.GoMap<go.GoString, go.Slice<go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>>>) : go.GoMap<go.GoString, go.Slice<go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>>>);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L944"
        if ((@:checkr _p ?? throw "null pointer dereference")._keys == null) {
            (@:checkr _p ?? throw "null pointer dereference")._keys = ({
                final x = new go.GoMap.GoRefMap<go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, go.Slice<go.GoString>>();
                {};
                cast x;
            } : go.GoMap<go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>, go.Slice<go.GoString>>);
        };
        (@:checkr _p ?? throw "null pointer dereference")._conns[_key] = (((@:checkr _p ?? throw "null pointer dereference")._conns[_key] ?? (null : go.Slice<go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>>)).__append__(_cc) : go.Slice<go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>>);
        (@:checkr _p ?? throw "null pointer dereference")._keys[_cc] = (((@:checkr _p ?? throw "null pointer dereference")._keys[_cc] ?? (null : go.Slice<go.GoString>)).__append__(_key?.__copy__()) : go.Slice<go.GoString>);
    }
    @:keep
    @:tdfield
    static public function _addConnIfNeeded( _p:go.Ref<go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool>, _key:go.GoString, _t:go.Ref<go._internal.net.http.Http_t_http2transport.T_http2Transport>, _c:go.Ref<go._internal.crypto.tls.Tls_conn.Conn>):{ var _0 : Bool; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool> = _p;
        var _used = false, _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L883"
        (@:checkr _p ?? throw "null pointer dereference")._mu.lock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L884"
        if (((@:checkr _p ?? throw "null pointer dereference")._conns[_key] ?? (null : go.Slice<go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>>)) != null) for (__12 => _cc in ((@:checkr _p ?? throw "null pointer dereference")._conns[_key] ?? (null : go.Slice<go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>>))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L885"
            if (_cc.canTakeNewRequest()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L886"
                (@:checkr _p ?? throw "null pointer dereference")._mu.unlock();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L887"
                return {
                    @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.Error; } = { _0 : false, _1 : (null : go.Error) };
                    _used = __tmp__._0;
                    _err = __tmp__._1;
                    __tmp__;
                };
            };
        };
        var __tmp__ = ((@:checkr _p ?? throw "null pointer dereference")._addConnCalls != null && (@:checkr _p ?? throw "null pointer dereference")._addConnCalls.__exists__(_key?.__copy__()) ? { _0 : (@:checkr _p ?? throw "null pointer dereference")._addConnCalls[_key?.__copy__()], _1 : true } : { _0 : (null : go.Ref<go._internal.net.http.Http_t_http2addconncall.T_http2addConnCall>), _1 : false }), _call:go.Ref<go._internal.net.http.Http_t_http2addconncall.T_http2addConnCall> = __tmp__._0, _dup:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L891"
        if (!_dup) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L892"
            if ((@:checkr _p ?? throw "null pointer dereference")._addConnCalls == null) {
                (@:checkr _p ?? throw "null pointer dereference")._addConnCalls = (({
                    final x = new go.GoMap.GoStringMap<go.Ref<go._internal.net.http.Http_t_http2addconncall.T_http2addConnCall>>();
                    x.__defaultValue__ = () -> (null : go.Ref<go._internal.net.http.Http_t_http2addconncall.T_http2addConnCall>);
                    {};
                    x;
                } : go.GoMap<go.GoString, go.Ref<go._internal.net.http.Http_t_http2addconncall.T_http2addConnCall>>) : go.GoMap<go.GoString, go.Ref<go._internal.net.http.Http_t_http2addconncall.T_http2addConnCall>>);
            };
            _call = (go.Go.setRef(({ _p : _p, _done : (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>(0, () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>) } : go._internal.net.http.Http_t_http2addconncall.T_http2addConnCall), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2addconncalldott_http2addconncall.__type__godot_internaldotnetdothttpdotHttp_t_http2addconncalldotT_http2addConnCall })) : go.Ref<go._internal.net.http.Http_t_http2addconncall.T_http2addConnCall>);
            (@:checkr _p ?? throw "null pointer dereference")._addConnCalls[_key] = _call;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L900"
            {
                final __tmp__0 = _t;
final __tmp__1 = _key?.__copy__();
final __tmp__2 = _c;
                go.Go.routine(() -> _call._run(__tmp__0, __tmp__1, __tmp__2));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L902"
        (@:checkr _p ?? throw "null pointer dereference")._mu.unlock();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L904"
        (@:checkr _call ?? throw "null pointer dereference")._done.__get__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L905"
        if ((@:checkr _call ?? throw "null pointer dereference")._err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L906"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.Error; } = { _0 : false, _1 : (@:checkr _call ?? throw "null pointer dereference")._err };
                _used = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L908"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : Bool; var _1 : go.Error; } = { _0 : !_dup, _1 : (null : go.Error) };
            _used = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function _getStartDialLocked( _p:go.Ref<go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool>, _ctx:go._internal.context.Context_context.Context, _addr:go.GoString):go.Ref<go._internal.net.http.Http_t_http2dialcall.T_http2dialCall> {
        @:recv var _p:go.Ref<go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L846"
        {
            var __tmp__ = ((@:checkr _p ?? throw "null pointer dereference")._dialing != null && (@:checkr _p ?? throw "null pointer dereference")._dialing.__exists__(_addr?.__copy__()) ? { _0 : (@:checkr _p ?? throw "null pointer dereference")._dialing[_addr?.__copy__()], _1 : true } : { _0 : (null : go.Ref<go._internal.net.http.Http_t_http2dialcall.T_http2dialCall>), _1 : false }), _call:go.Ref<go._internal.net.http.Http_t_http2dialcall.T_http2dialCall> = __tmp__._0, _ok:Bool = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L848"
                return _call;
            };
        };
        var _call = (go.Go.setRef(({ _p : _p, _done : (new go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>(0, () -> ({  } : go._internal.net.http.Http_t__struct_0.T__struct_0)) : go.Chan<go._internal.net.http.Http_t__struct_0.T__struct_0>), _ctx : _ctx } : go._internal.net.http.Http_t_http2dialcall.T_http2dialCall), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2dialcalldott_http2dialcall.__type__godot_internaldotnetdothttpdotHttp_t_http2dialcalldotT_http2dialCall })) : go.Ref<go._internal.net.http.Http_t_http2dialcall.T_http2dialCall>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L851"
        if ((@:checkr _p ?? throw "null pointer dereference")._dialing == null) {
            (@:checkr _p ?? throw "null pointer dereference")._dialing = (({
                final x = new go.GoMap.GoStringMap<go.Ref<go._internal.net.http.Http_t_http2dialcall.T_http2dialCall>>();
                x.__defaultValue__ = () -> (null : go.Ref<go._internal.net.http.Http_t_http2dialcall.T_http2dialCall>);
                {};
                x;
            } : go.GoMap<go.GoString, go.Ref<go._internal.net.http.Http_t_http2dialcall.T_http2dialCall>>) : go.GoMap<go.GoString, go.Ref<go._internal.net.http.Http_t_http2dialcall.T_http2dialCall>>);
        };
        (@:checkr _p ?? throw "null pointer dereference")._dialing[_addr] = _call;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L855"
        {
            final __tmp__0 = (@:checkr _call ?? throw "null pointer dereference")._ctx;
final __tmp__1 = _addr?.__copy__();
            go.Go.routine(() -> _call._dial(__tmp__0, __tmp__1));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L856"
        return _call;
    }
    @:keep
    @:tdfield
    static public function _getClientConn( _p:go.Ref<go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool>, _req:go.Ref<go._internal.net.http.Http_request.Request>, _addr:go.GoString, _dialOnMiss:Bool):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L786"
        if ((go._internal.net.http.Http__http2isconnectioncloserequest._http2isConnectionCloseRequest(_req) && _dialOnMiss : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L788"
            go._internal.net.http.Http__http2tracegetconn._http2traceGetConn(_req, _addr?.__copy__());
            {};
            var __tmp__ = (@:checkr _p ?? throw "null pointer dereference")._t._dialClientConn(_req.context(), _addr?.__copy__(), true), _cc:go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L791"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L792"
                return { _0 : null, _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L794"
            return { _0 : _cc, _1 : (null : go.Error) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L796"
        while (true) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L797"
            (@:checkr _p ?? throw "null pointer dereference")._mu.lock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L798"
            if (((@:checkr _p ?? throw "null pointer dereference")._conns[_addr] ?? (null : go.Slice<go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>>)) != null) for (__12 => _cc in ((@:checkr _p ?? throw "null pointer dereference")._conns[_addr] ?? (null : go.Slice<go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>>))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L799"
                if (_cc.reserveNewRequest()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L803"
                    if (!(@:checkr _cc ?? throw "null pointer dereference")._getConnCalled) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L804"
                        go._internal.net.http.Http__http2tracegetconn._http2traceGetConn(_req, _addr?.__copy__());
                    };
                    (@:checkr _cc ?? throw "null pointer dereference")._getConnCalled = false;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L807"
                    (@:checkr _p ?? throw "null pointer dereference")._mu.unlock();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L808"
                    return { _0 : _cc, _1 : (null : go.Error) };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L811"
            if (!_dialOnMiss) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L812"
                (@:checkr _p ?? throw "null pointer dereference")._mu.unlock();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L813"
                return { _0 : null, _1 : go._internal.net.http.Http__http2errnocachedconn._http2ErrNoCachedConn };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L815"
            go._internal.net.http.Http__http2tracegetconn._http2traceGetConn(_req, _addr?.__copy__());
            var _call = _p._getStartDialLocked(_req.context(), _addr?.__copy__());
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L817"
            (@:checkr _p ?? throw "null pointer dereference")._mu.unlock();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L818"
            (@:checkr _call ?? throw "null pointer dereference")._done.__get__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L819"
            if (go._internal.net.http.Http__http2shouldretrydial._http2shouldRetryDial(_call, _req)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L820"
                continue;
            };
            var __tv0 = (@:checkr _call ?? throw "null pointer dereference")._res, __tv1 = ((@:checkr _call ?? throw "null pointer dereference")._err : go.Error);
var _err = __tv1, _cc = __tv0;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L823"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L824"
                return { _0 : null, _1 : _err };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L826"
            if (_cc.reserveNewRequest()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L827"
                return { _0 : _cc, _1 : (null : go.Error) };
            };
        };
    }
    @:keep
    @:tdfield
    static public function getClientConn( _p:go.Ref<go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool>, _req:go.Ref<go._internal.net.http.Http_request.Request>, _addr:go.GoString):{ var _0 : go.Ref<go._internal.net.http.Http_t_http2clientconn.T_http2ClientConn>; var _1 : go.Error; } {
        @:recv var _p:go.Ref<go._internal.net.http.Http_t_http2clientconnpool.T_http2clientConnPool> = _p;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L776"
        return _p._getClientConn(_req, _addr?.__copy__(), true);
    }
}
