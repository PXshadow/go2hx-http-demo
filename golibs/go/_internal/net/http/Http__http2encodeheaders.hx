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
function _http2encodeHeaders(_enc:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_encoder.Encoder>, _h:go._internal.net.http.Http_header.Header, _keys:go.Slice<go.GoString>):Void {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10589"
            if (_keys == null) {
                var _sorter = (go.Go.typeAssert(go._internal.net.http.Http__http2sorterpool._http2sorterPool.get(), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2sorterdott_http2sorter.__type__godot_internaldotnetdothttpdotHttp_t_http2sorterdotT_http2sorter })) : go.Ref<go._internal.net.http.Http_t_http2sorter.T_http2sorter>);
                {
                    var _a0 = _sorter;
                    final __f__ = go._internal.net.http.Http__http2sorterpool._http2sorterPool.put;
                    __deferstack__.unshift({ ran : false, f : () -> __f__(new go.AnyInterface(go.Go.asInterface(_a0, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2sorterdott_http2sorter.__type__godot_internaldotnetdothttpdotHttp_t_http2sorterdotT_http2sorter), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2sorterdott_http2sorter.__type__godot_internaldotnetdothttpdotHttp_t_http2sorterdotT_http2sorter })))) });
                };
                _keys = _sorter.keys(_h);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10597"
            if (_keys != null) for (__12 => _k in _keys) {
                var _vv = (_h[_k] ?? (null : go.Slice<go.GoString>));
                var __tmp__ = go._internal.net.http.Http__http2lowerheader._http2lowerHeader(_k?.__copy__()), _k:go.GoString = __tmp__._0, _ascii:Bool = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10600"
                if (!_ascii) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10603"
                    continue;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10605"
                if (!go._internal.net.http.Http__http2validwireheaderfieldname._http2validWireHeaderFieldName(_k?.__copy__())) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10609"
                    continue;
                };
                var _isTE = (_k == (("transfer-encoding" : go.GoString)) : Bool);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10612"
                if (_vv != null) for (__13 => _v in _vv) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10613"
                    if (!_internal.golangdotorg.x.net.http.httpguts.Httpguts_validheaderfieldvalue.validHeaderFieldValue(_v?.__copy__())) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10616"
                        continue;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10619"
                    if ((_isTE && (_v != ("trailers" : go.GoString)) : Bool)) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10620"
                        continue;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L10622"
                    go._internal.net.http.Http__http2enckv._http2encKV(_enc, _k?.__copy__(), _v?.__copy__());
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
