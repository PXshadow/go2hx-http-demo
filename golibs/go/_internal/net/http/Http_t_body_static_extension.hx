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
@:keep @:allow(go._internal.net.http.Http.T_body_asInterface) class T_body_static_extension {
    @:keep
    @:tdfield
    static public function _registerOnHitEOF( _b:go.Ref<go._internal.net.http.Http_t_body.T_body>, _fn:() -> Void):Void {
        @:recv var _b:go.Ref<go._internal.net.http.Http_t_body.T_body> = _b;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L1023"
            (@:checkr _b ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _b ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            (@:checkr _b ?? throw "null pointer dereference")._onHitEOF = _fn;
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
    static public function _bodyRemains( _b:go.Ref<go._internal.net.http.Http_t_body.T_body>):Bool {
        @:recv var _b:go.Ref<go._internal.net.http.Http_t_body.T_body> = _b;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L1017"
            (@:checkr _b ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _b ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L1019"
            {
                final __ret__:Bool = !(@:checkr _b ?? throw "null pointer dereference")._sawEOF;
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
                return false;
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
                return false;
            };
        };
    }
    @:keep
    @:tdfield
    static public function _didEarlyClose( _b:go.Ref<go._internal.net.http.Http_t_body.T_body>):Bool {
        @:recv var _b:go.Ref<go._internal.net.http.Http_t_body.T_body> = _b;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L1009"
            (@:checkr _b ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _b ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L1011"
            {
                final __ret__:Bool = (@:checkr _b ?? throw "null pointer dereference")._earlyClose;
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
                return false;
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
                return false;
            };
        };
    }
    @:keep
    @:tdfield
    static public function close( _b:go.Ref<go._internal.net.http.Http_t_body.T_body>):go.Error {
        @:recv var _b:go.Ref<go._internal.net.http.Http_t_body.T_body> = _b;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L968"
            (@:checkr _b ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _b ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L970"
            if ((@:checkr _b ?? throw "null pointer dereference")._closed) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L971"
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
            var _err:go.Error = (null : go.Error);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L974"
            if ((@:checkr _b ?? throw "null pointer dereference")._sawEOF) {} else if ((({
                final value = (@:checkr _b ?? throw "null pointer dereference")._hdr;
                (value == null || (value : Dynamic).__nil__);
            }) && (@:checkr _b ?? throw "null pointer dereference")._closing : Bool)) {} else if ((@:checkr _b ?? throw "null pointer dereference")._doEarlyClose) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L983"
                {
                    var __tmp__ = @:castTranslate try {
                        { _0 : (go.Go.typeAssert(({
                            final __t__ = (@:checkr _b ?? throw "null pointer dereference")._src;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_limitedreaderdotlimitedreader.__type__godot_internaldotiodotIo_limitedreaderdotLimitedReader })) : go.Ref<go._internal.io.Io_limitedreader.LimitedReader>), _1 : true };
                    } catch(__exception__) {
                        { _0 : (null : go.Ref<go._internal.io.Io_limitedreader.LimitedReader>), _1 : false };
                    }, _lr = __tmp__._0, _ok = __tmp__._1;
                    if ((_ok && ((@:checkr _lr ?? throw "null pointer dereference").n > (262144i64 : go.GoInt64) : Bool) : Bool)) {
                        (@:checkr _b ?? throw "null pointer dereference")._earlyClose = true;
                    } else {
                        var _n:go.GoInt64 = (0 : go.GoInt64);
                        {
                            var __tmp__ = go._internal.io.Io_copyn.copyN(go._internal.io.Io_discard.discard, go.Go.asInterface((new go._internal.net.http.Http_t_bodylocked.T_bodyLocked(_b) : go._internal.net.http.Http_t_bodylocked.T_bodyLocked), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_bodylockeddott_bodylocked.__type__godot_internaldotnetdothttpdotHttp_t_bodylockeddotT_bodyLocked), (262144i64 : go.GoInt64));
                            _n = @:tmpset0 __tmp__._0;
                            _err = @:tmpset0 __tmp__._1;
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L992"
                        if (({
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
                            _err = (null : go.Error);
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L995"
                        if (_n == ((262144i64 : go.GoInt64))) {
                            (@:checkr _b ?? throw "null pointer dereference")._earlyClose = true;
                        };
                    };
                };
            } else {
                {
                    var __tmp__ = go._internal.io.Io_copy.copy(go._internal.io.Io_discard.discard, go.Go.asInterface((new go._internal.net.http.Http_t_bodylocked.T_bodyLocked(_b) : go._internal.net.http.Http_t_bodylocked.T_bodyLocked), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_bodylockeddott_bodylocked.__type__godot_internaldotnetdothttpdotHttp_t_bodylockeddotT_bodyLocked));
                    _err = @:tmpset0 __tmp__._1;
                };
            };
            (@:checkr _b ?? throw "null pointer dereference")._closed = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L1005"
            {
                for (defer in __deferstack__) {
                    if (defer.ran) continue;
                    defer.ran = true;
                    defer.f();
                };
                return _err;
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
    static public function _unreadDataSizeLocked( _b:go.Ref<go._internal.net.http.Http_t_body.T_body>):go.GoInt64 {
        @:recv var _b:go.Ref<go._internal.net.http.Http_t_body.T_body> = _b;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L961"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = (@:checkr _b ?? throw "null pointer dereference")._src;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_limitedreaderdotlimitedreader.__type__godot_internaldotiodotIo_limitedreaderdotLimitedReader })) : go.Ref<go._internal.io.Io_limitedreader.LimitedReader>), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go.Ref<go._internal.io.Io_limitedreader.LimitedReader>), _1 : false };
            }, _lr = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L962"
                return (@:checkr _lr ?? throw "null pointer dereference").n;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L964"
        return (-1i64 : go.GoInt64);
    }
    @:keep
    @:tdfield
    static public function _readTrailer( _b:go.Ref<go._internal.net.http.Http_t_body.T_body>):go.Error {
        @:recv var _b:go.Ref<go._internal.net.http.Http_t_body.T_body> = _b;
        var __tmp__ = (@:checkr _b ?? throw "null pointer dereference")._r.peek((2 : go.GoInt)), _buf:go.Slice<go.GoUInt8> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L908"
        if (go._internal.bytes.Bytes_equal.equal(_buf, go._internal.net.http.Http__singlecrlf._singleCRLF)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L909"
            (@:checkr _b ?? throw "null pointer dereference")._r.discard((2 : go.GoInt));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L910"
            return (null : go.Error);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L912"
        if (((_buf.length) < (2 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L913"
            return go._internal.net.http.Http__errtrailereof._errTrailerEOF;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L915"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L916"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L927"
        if (!go._internal.net.http.Http__seeupcomingdoublecrlf._seeUpcomingDoubleCRLF((@:checkr _b ?? throw "null pointer dereference")._r)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L928"
            return go._internal.errors.Errors_new_.new_(("http: suspiciously long trailer after chunked body" : go.GoString));
        };
        var __tmp__ = go._internal.net.textproto.Textproto_newreader.newReader((@:checkr _b ?? throw "null pointer dereference")._r).readMIMEHeader(), _hdr:go._internal.net.textproto.Textproto_mimeheader.MIMEHeader = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L932"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L933"
            if (({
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
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L934"
                return go._internal.net.http.Http__errtrailereof._errTrailerEOF;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L936"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L938"
        {
            final __type__ = (@:checkr _b ?? throw "null pointer dereference")._hdr;
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest }))) {
                var _rr:go.Ref<go._internal.net.http.Http_request.Request> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_request.Request>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_request.Request>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_request.Request>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L940"
                go._internal.net.http.Http__mergesetheader._mergeSetHeader((go.Go.setRef((@:checkr _rr ?? throw "null pointer dereference").trailer, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader })) : go.Ref<go._internal.net.http.Http_header.Header>), (_hdr : go._internal.net.http.Http_header.Header));
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsedotresponse.__type__godot_internaldotnetdothttpdotHttp_responsedotResponse }))) {
                var _rr:go.Ref<go._internal.net.http.Http_response.Response> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_response.Response>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_response.Response>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_response.Response>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L942"
                go._internal.net.http.Http__mergesetheader._mergeSetHeader((go.Go.setRef((@:checkr _rr ?? throw "null pointer dereference").trailer, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader })) : go.Ref<go._internal.net.http.Http_header.Header>), (_hdr : go._internal.net.http.Http_header.Header));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L944"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _readLocked( _b:go.Ref<go._internal.net.http.Http_t_body.T_body>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.net.http.Http_t_body.T_body> = _b;
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L836"
        if ((@:checkr _b ?? throw "null pointer dereference")._sawEOF) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L837"
            return {
                @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.io.Io_eof.eOF };
                _n = __tmp__._0;
                _err = __tmp__._1;
                __tmp__;
            };
        };
        {
            var __tmp__ = (@:checkr _b ?? throw "null pointer dereference")._src.read(_p);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L841"
        if (({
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
            (@:checkr _b ?? throw "null pointer dereference")._sawEOF = true;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L844"
            if (({
                final value = (@:checkr _b ?? throw "null pointer dereference")._hdr;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            })) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L845"
                {
                    var _e = (_b._readTrailer() : go.Error);
                    if (_e != null) {
                        _err = _e;
                        (@:checkr _b ?? throw "null pointer dereference")._sawEOF = false;
                        (@:checkr _b ?? throw "null pointer dereference")._closed = true;
                    };
                };
                (@:checkr _b ?? throw "null pointer dereference")._hdr = (null : go.AnyInterface);
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L858"
                {
                    var __tmp__ = @:castTranslate try {
                        { _0 : (go.Go.typeAssert(({
                            final __t__ = (@:checkr _b ?? throw "null pointer dereference")._src;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_limitedreaderdotlimitedreader.__type__godot_internaldotiodotIo_limitedreaderdotLimitedReader })) : go.Ref<go._internal.io.Io_limitedreader.LimitedReader>), _1 : true };
                    } catch(__exception__) {
                        { _0 : (null : go.Ref<go._internal.io.Io_limitedreader.LimitedReader>), _1 : false };
                    }, _lr = __tmp__._0, _ok = __tmp__._1;
                    if ((_ok && ((@:checkr _lr ?? throw "null pointer dereference").n > (0i64 : go.GoInt64) : Bool) : Bool)) {
                        _err = go._internal.io.Io_errunexpectedeof.errUnexpectedEOF;
                    };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L869"
        if (((_err == null) && (_n > (0 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L870"
            {
                var __tmp__ = @:castTranslate try {
                    { _0 : (go.Go.typeAssert(({
                        final __t__ = (@:checkr _b ?? throw "null pointer dereference")._src;
                        if (__t__ == null) {
                            new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                        } else {
                            new go.AnyInterface(__t__, __t__.__underlying__().type);
                        };
                    }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_limitedreaderdotlimitedreader.__type__godot_internaldotiodotIo_limitedreaderdotLimitedReader })) : go.Ref<go._internal.io.Io_limitedreader.LimitedReader>), _1 : true };
                } catch(__exception__) {
                    { _0 : (null : go.Ref<go._internal.io.Io_limitedreader.LimitedReader>), _1 : false };
                }, _lr = __tmp__._0, _ok = __tmp__._1;
                if ((_ok && ((@:checkr _lr ?? throw "null pointer dereference").n == (0i64 : go.GoInt64)) : Bool)) {
                    _err = go._internal.io.Io_eof.eOF;
                    (@:checkr _b ?? throw "null pointer dereference")._sawEOF = true;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L876"
        if (((@:checkr _b ?? throw "null pointer dereference")._sawEOF && ((@:checkr _b ?? throw "null pointer dereference")._onHitEOF != null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L877"
            (@:checkr _b ?? throw "null pointer dereference")._onHitEOF();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L880"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : _n, _1 : _err };
            _n = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
    @:keep
    @:tdfield
    static public function read( _b:go.Ref<go._internal.net.http.Http_t_body.T_body>, _p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } {
        @:recv var _b:go.Ref<go._internal.net.http.Http_t_body.T_body> = _b;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _n = (0 : go.GoInt), _err = (null : go.Error);
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L826"
            (@:checkr _b ?? throw "null pointer dereference")._mu.lock();
            {
                final __f__ = (@:checkr _b ?? throw "null pointer dereference")._mu.unlock;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L828"
            if ((@:checkr _b ?? throw "null pointer dereference")._closed) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L829"
                {
                    final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.GoInt; var _1 : go.Error; } = { _0 : (0 : go.GoInt), _1 : go._internal.net.http.Http_errbodyreadafterclose.errBodyReadAfterClose };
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
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L831"
            {
                final __ret__:{ var _0 : go.GoInt; var _1 : go.Error; } = _b._readLocked(_p);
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
}
