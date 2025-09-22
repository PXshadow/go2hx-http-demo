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
@:keep @:allow(go._internal.net.http.Http.T_transferWriter_asInterface) class T_transferWriter_static_extension {
    @:keep
    @:tdfield
    static public function _unwrapBody( _t:go.Ref<go._internal.net.http.Http_t_transferwriter.T_transferWriter>):go._internal.io.Io_reader.Reader {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_transferwriter.T_transferWriter> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L425"
        {
            var __tmp__ = go._internal.net.http.Http__unwrapnopcloser._unwrapNopCloser((@:checkr _t ?? throw "null pointer dereference").body), _r:go._internal.io.Io_reader.Reader = __tmp__._0, _ok:Bool = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L426"
                return _r;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L428"
        {
            var __tmp__ = @:castTranslate try {
                { _0 : (go.Go.typeAssert(({
                    final __t__ = (@:checkr _t ?? throw "null pointer dereference").body;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_readtrackingbodydott_readtrackingbody.__type__godot_internaldotnetdothttpdotHttp_t_readtrackingbodydotT_readTrackingBody })) : go.Ref<go._internal.net.http.Http_t_readtrackingbody.T_readTrackingBody>), _1 : true };
            } catch(__exception__) {
                { _0 : (null : go.Ref<go._internal.net.http.Http_t_readtrackingbody.T_readTrackingBody>), _1 : false };
            }, _r = __tmp__._0, _ok = __tmp__._1;
            if (_ok) {
                (@:checkr _r ?? throw "null pointer dereference")._didRead = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L430"
                return (@:checkr _r ?? throw "null pointer dereference").readCloser;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L432"
        return (@:checkr _t ?? throw "null pointer dereference").body;
    }
    @:keep
    @:tdfield
    static public function _doBodyCopy( _t:go.Ref<go._internal.net.http.Http_t_transferwriter.T_transferWriter>, _dst:go._internal.io.Io_writer.Writer, _src:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; } {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_transferwriter.T_transferWriter> = _t;
        var _n = (0 : go.GoInt64), _err = (null : go.Error);
        {
            var __tmp__ = go._internal.io.Io_copy.copy(_dst, _src);
            _n = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L413"
        if (((_err != null) && (({
            final __t__ = _err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }) != ({
            final __t__ = go._internal.io.Io_eof.eOF;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        })) : Bool)) {
            (@:checkr _t ?? throw "null pointer dereference")._bodyReadError = _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L416"
        return { _0 : _n, _1 : _err };
    }
    @:keep
    @:tdfield
    static public function _writeBody( _t:go.Ref<go._internal.net.http.Http_t_transferwriter.T_transferWriter>, _w:go._internal.io.Io_writer.Writer):go.Error {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_transferwriter.T_transferWriter> = _t;
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        var _err = (null : go.Error);
        try {
            var _ncopy:go.GoInt64 = (0 : go.GoInt64);
            var _closed = (false : Bool);
            {
                __deferstack__.unshift({ ran : false, f : () -> ({
                    var a = function():Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L340"
                        if ((_closed || ((@:checkr _t ?? throw "null pointer dereference").bodyCloser == null) : Bool)) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L341"
                            return;
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L343"
                        {
                            var _closeErr = ((@:checkr _t ?? throw "null pointer dereference").bodyCloser.close() : go.Error);
                            if (((_closeErr != null) && (_err == null) : Bool)) {
                                _err = _closeErr;
                            };
                        };
                    };
                    a();
                }) });
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L352"
            if ((@:checkr _t ?? throw "null pointer dereference").body != null) {
                var _body = _t._unwrapBody();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L354"
                if (go._internal.net.http.Http__chunked._chunked((@:checkr _t ?? throw "null pointer dereference").transferEncoding)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L355"
                    {
                        var __tmp__ = @:castTranslate try {
                            { _0 : (go.Go.typeAssert(({
                                final __t__ = _w;
                                if (__t__ == null) {
                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter)).__setNil__();
                                } else {
                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                };
                            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_writerdotwriter.__type__godot_internaldotbufiodotBufio_writerdotWriter })) : go.Ref<go._internal.bufio.Bufio_writer.Writer>), _1 : true };
                        } catch(__exception__) {
                            { _0 : (null : go.Ref<go._internal.bufio.Bufio_writer.Writer>), _1 : false };
                        }, _bw = __tmp__._0, _ok = __tmp__._1;
                        if ((_ok && !(@:checkr _t ?? throw "null pointer dereference").isResponse : Bool)) {
                            _w = go.Go.asInterface((go.Go.setRef(({ writer : _bw } : go._internal.net.http.internal.Internal_flushafterchunkwriter.FlushAfterChunkWriter), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdotinternaldotinternal_flushafterchunkwriterdotflushafterchunkwriter.__type__godot_internaldotnetdothttpdotinternaldotInternal_flushafterchunkwriterdotFlushAfterChunkWriter })) : go.Ref<go._internal.net.http.internal.Internal_flushafterchunkwriter.FlushAfterChunkWriter>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdotinternaldotinternal_flushafterchunkwriterdotflushafterchunkwriter.__type__godot_internaldotnetdothttpdotinternaldotInternal_flushafterchunkwriterdotFlushAfterChunkWriter }));
                        };
                    };
                    var _cw = (go._internal.net.http.internal.Internal_newchunkedwriter.newChunkedWriter(_w) : go._internal.io.Io_writecloser.WriteCloser);
                    {
                        var __tmp__ = _t._doBodyCopy(_cw, _body);
                        _err = @:tmpset0 __tmp__._1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L360"
                    if (_err == null) {
                        _err = _cw.close();
                    };
                } else if ((@:checkr _t ?? throw "null pointer dereference").contentLength == ((-1i64 : go.GoInt64))) {
                    var _dst = (_w : go._internal.io.Io_writer.Writer);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L365"
                    if ((@:checkr _t ?? throw "null pointer dereference").method == (("CONNECT" : go.GoString))) {
                        _dst = go.Go.asInterface((new go._internal.net.http.Http_t_bufioflushwriter.T_bufioFlushWriter(_dst) : go._internal.net.http.Http_t_bufioflushwriter.T_bufioFlushWriter), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_bufioflushwriterdott_bufioflushwriter.__type__godot_internaldotnetdothttpdotHttp_t_bufioflushwriterdotT_bufioFlushWriter);
                    };
                    {
                        var __tmp__ = _t._doBodyCopy(_dst, _body);
                        _ncopy = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._1;
                    };
                } else {
                    {
                        var __tmp__ = _t._doBodyCopy(_w, go._internal.io.Io_limitreader.limitReader(_body, (@:checkr _t ?? throw "null pointer dereference").contentLength));
                        _ncopy = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L371"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L372"
                        {
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return _err;
                        };
                    };
                    var _nextra:go.GoInt64 = (0 : go.GoInt64);
                    {
                        var __tmp__ = _t._doBodyCopy(go._internal.io.Io_discard.discard, _body);
                        _nextra = @:tmpset0 __tmp__._0;
                        _err = @:tmpset0 __tmp__._1;
                    };
                    _ncopy = (_ncopy + (_nextra) : go.GoInt64);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L378"
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L379"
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
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L382"
            if ((@:checkr _t ?? throw "null pointer dereference").bodyCloser != null) {
                _closed = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L384"
                {
                    var _err = ((@:checkr _t ?? throw "null pointer dereference").bodyCloser.close() : go.Error);
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L385"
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
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L389"
            if (((!(@:checkr _t ?? throw "null pointer dereference").responseToHEAD && (@:checkr _t ?? throw "null pointer dereference").contentLength != ((-1i64 : go.GoInt64)) : Bool) && ((@:checkr _t ?? throw "null pointer dereference").contentLength != _ncopy) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L390"
                {
                    final __ret__:go.Error = _err = go._internal.fmt.Fmt_errorf.errorf(("http: ContentLength=%d with Body length %d" : go.GoString), new go.AnyInterface((@:checkr _t ?? throw "null pointer dereference").contentLength, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int64_kind))), new go.AnyInterface(_ncopy, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int64_kind))));
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return __ret__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L394"
            if (go._internal.net.http.Http__chunked._chunked((@:checkr _t ?? throw "null pointer dereference").transferEncoding)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L396"
                if ((@:checkr _t ?? throw "null pointer dereference").trailer != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L397"
                    {
                        var _err = ((@:checkr _t ?? throw "null pointer dereference").trailer.write(_w) : go.Error);
                        if (_err != null) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L398"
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
                };
                {
                    var __tmp__ = go._internal.io.Io_writestring.writeString(_w, ("\r\n" : go.GoString));
                    _err = @:tmpset0 __tmp__._1;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L404"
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
                return _err;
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
                return _err;
            };
        };
    }
    @:keep
    @:tdfield
    static public function _writeHeader( _t:go.Ref<go._internal.net.http.Http_t_transferwriter.T_transferWriter>, _w:go._internal.io.Io_writer.Writer, _trace:go.Ref<go._internal.net.http.httptrace.Httptrace_clienttrace.ClientTrace>):go.Error {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_transferwriter.T_transferWriter> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L277"
        if (((@:checkr _t ?? throw "null pointer dereference").close && !go._internal.net.http.Http__hastoken._hasToken((@:checkr _t ?? throw "null pointer dereference").header._get(("Connection" : go.GoString))?.__copy__(), ("close" : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L278"
            {
                var __tmp__ = go._internal.io.Io_writestring.writeString(_w, ("Connection: close\r\n" : go.GoString)), __12:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L279"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L281"
            if ((({
                final value = _trace;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && ((@:checkr _trace ?? throw "null pointer dereference").wroteHeaderField != null) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L282"
                (@:checkr _trace ?? throw "null pointer dereference").wroteHeaderField(("Connection" : go.GoString), (new go.Slice<go.GoString>(1, 1, ...[("close" : go.GoString)]).__setString__() : go.Slice<go.GoString>));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L289"
        if (_t._shouldSendContentLength()) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L290"
            {
                var __tmp__ = go._internal.io.Io_writestring.writeString(_w, ("Content-Length: " : go.GoString)), __12:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L291"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L293"
            {
                var __tmp__ = go._internal.io.Io_writestring.writeString(_w, (go._internal.strconv.Strconv_formatint.formatInt((@:checkr _t ?? throw "null pointer dereference").contentLength, (10 : go.GoInt)) + ("\r\n" : go.GoString)?.__copy__() : go.GoString)?.__copy__()), __13:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L294"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L296"
            if ((({
                final value = _trace;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && ((@:checkr _trace ?? throw "null pointer dereference").wroteHeaderField != null) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L297"
                (@:checkr _trace ?? throw "null pointer dereference").wroteHeaderField(("Content-Length" : go.GoString), (new go.Slice<go.GoString>(1, 1, ...[go._internal.strconv.Strconv_formatint.formatInt((@:checkr _t ?? throw "null pointer dereference").contentLength, (10 : go.GoInt))?.__copy__()]).__setString__() : go.Slice<go.GoString>));
            };
        } else if (go._internal.net.http.Http__chunked._chunked((@:checkr _t ?? throw "null pointer dereference").transferEncoding)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L300"
            {
                var __tmp__ = go._internal.io.Io_writestring.writeString(_w, ("Transfer-Encoding: chunked\r\n" : go.GoString)), __12:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L301"
                    return _err;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L303"
            if ((({
                final value = _trace;
                (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
            }) && ((@:checkr _trace ?? throw "null pointer dereference").wroteHeaderField != null) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L304"
                (@:checkr _trace ?? throw "null pointer dereference").wroteHeaderField(("Transfer-Encoding" : go.GoString), (new go.Slice<go.GoString>(1, 1, ...[("chunked" : go.GoString)]).__setString__() : go.Slice<go.GoString>));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L309"
        if ((@:checkr _t ?? throw "null pointer dereference").trailer != null) {
            var _keys = (new go.Slice<go.GoString>((0 : go.GoInt).toBasic(), ((@:checkr _t ?? throw "null pointer dereference").trailer.length)).__setString__() : go.Slice<go.GoString>);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L311"
            if ((@:checkr _t ?? throw "null pointer dereference").trailer != null) for (_k => _ in (@:checkr _t ?? throw "null pointer dereference").trailer) {
                _k = go._internal.net.http.Http_canonicalheaderkey.canonicalHeaderKey(_k?.__copy__())?.__copy__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L313"
                {
                    final __value__ = _k;
                    if (__value__ == (("Transfer-Encoding" : go.GoString)) || __value__ == (("Trailer" : go.GoString)) || __value__ == (("Content-Length" : go.GoString))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L315"
                        return go._internal.net.http.Http__badstringerror._badStringError(("invalid Trailer key" : go.GoString), _k?.__copy__());
                    };
                };
                _keys = (_keys.__append__(_k?.__copy__()) : go.Slice<go.GoString>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L319"
            if (((_keys.length) > (0 : go.GoInt) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L320"
                go._internal.sort.Sort_strings.strings(_keys);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L323"
                {
                    var __tmp__ = go._internal.io.Io_writestring.writeString(_w, ((("Trailer: " : go.GoString) + go._internal.strings.Strings_join.join(_keys, ("," : go.GoString))?.__copy__() : go.GoString) + ("\r\n" : go.GoString)?.__copy__() : go.GoString)?.__copy__()), __12:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L324"
                        return _err;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L326"
                if ((({
                    final value = _trace;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                }) && ((@:checkr _trace ?? throw "null pointer dereference").wroteHeaderField != null) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L327"
                    (@:checkr _trace ?? throw "null pointer dereference").wroteHeaderField(("Trailer" : go.GoString), _keys);
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L332"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function _shouldSendContentLength( _t:go.Ref<go._internal.net.http.Http_t_transferwriter.T_transferWriter>):Bool {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_transferwriter.T_transferWriter> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L253"
        if (go._internal.net.http.Http__chunked._chunked((@:checkr _t ?? throw "null pointer dereference").transferEncoding)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L254"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L256"
        if (((@:checkr _t ?? throw "null pointer dereference").contentLength > (0i64 : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L257"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L259"
        if (((@:checkr _t ?? throw "null pointer dereference").contentLength < (0i64 : go.GoInt64) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L260"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L263"
        if ((((@:checkr _t ?? throw "null pointer dereference").method == (("POST" : go.GoString)) || (@:checkr _t ?? throw "null pointer dereference").method == (("PUT" : go.GoString)) : Bool) || ((@:checkr _t ?? throw "null pointer dereference").method == ("PATCH" : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L264"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L266"
        if ((((@:checkr _t ?? throw "null pointer dereference").contentLength == (0i64 : go.GoInt64)) && go._internal.net.http.Http__isidentity._isIdentity((@:checkr _t ?? throw "null pointer dereference").transferEncoding) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L267"
            if ((((@:checkr _t ?? throw "null pointer dereference").method == ("GET" : go.GoString)) || ((@:checkr _t ?? throw "null pointer dereference").method == ("HEAD" : go.GoString)) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L268"
                return false;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L270"
            return true;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L273"
        return false;
    }
    @:keep
    @:tdfield
    static public function _probeRequestBody( _t:go.Ref<go._internal.net.http.Http_t_transferwriter.T_transferWriter>):Void {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_transferwriter.T_transferWriter> = _t;
        (@:checkr _t ?? throw "null pointer dereference").byteReadCh = (new go.Chan<go._internal.net.http.Http_t_readresult.T_readResult>((1 : go.GoInt).toBasic(), () -> ({} : go._internal.net.http.Http_t_readresult.T_readResult)) : go.Chan<go._internal.net.http.Http_t_readresult.T_readResult>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L208"
        go.Go.routine(() -> ({
            var a = function(_body:go._internal.io.Io_reader.Reader):Void {
                var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(1, 1).__setNumber32__();
                var _rres:go._internal.net.http.Http_t_readresult.T_readResult = ({} : go._internal.net.http.Http_t_readresult.T_readResult);
                {
                    var __tmp__ = _body.read((_buf.__slice__(0) : go.Slice<go.GoUInt8>));
                    _rres._n = @:tmpset0 __tmp__._0;
                    _rres._err = @:tmpset0 __tmp__._1;
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L212"
                if (_rres._n == ((1 : go.GoInt))) {
                    _rres._b = _buf[(0 : go.GoInt)];
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L215"
                (@:checkr _t ?? throw "null pointer dereference").byteReadCh.__send__(_rres?.__copy__());
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L216"
                if ((@:checkr _t ?? throw "null pointer dereference").byteReadCh != null) (@:checkr _t ?? throw "null pointer dereference").byteReadCh.__close__();
            };
            a((@:checkr _t ?? throw "null pointer dereference").body);
        }));
        var _timer = go._internal.time.Time_newtimer.newTimer((200000000i64 : go._internal.time.Time_duration.Duration));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L219"
        {
            var __select__ = true;
            var __c__0 = null;
var __c__1 = null;
            while (__select__) {
                if ({
                    if (__c__0 == null) {
                        __c__0 = (@:checkr _t ?? throw "null pointer dereference").byteReadCh;
                    };
                    __c__0 != null && __c__0.__isGet__(true);
                }) {
                    __select__ = false;
                    {
                        var _rres = __c__0.__get__();
                        {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L221"
                            _timer.stop();
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L222"
                            if (((_rres._n == (0 : go.GoInt)) && (({
                                final __t__ = _rres._err;
                                if (__t__ == null) {
                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                } else {
                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                };
                            }) == ({
                                final __t__ = go._internal.io.Io_eof.eOF;
                                if (__t__ == null) {
                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                                } else {
                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                };
                            })) : Bool)) {
                                (@:checkr _t ?? throw "null pointer dereference").body = (null : go._internal.io.Io_reader.Reader);
                                (@:checkr _t ?? throw "null pointer dereference").contentLength = (0i64 : go.GoInt64);
                            } else if (_rres._n == ((1 : go.GoInt))) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L227"
                                if (_rres._err != null) {
                                    (@:checkr _t ?? throw "null pointer dereference").body = go._internal.io.Io_multireader.multiReader(go.Go.asInterface((go.Go.setRef(({ _b : _rres._b } : go._internal.net.http.Http_t_bytereader.T_byteReader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_bytereaderdott_bytereader.__type__godot_internaldotnetdothttpdotHttp_t_bytereaderdotT_byteReader })) : go.Ref<go._internal.net.http.Http_t_bytereader.T_byteReader>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_bytereaderdott_bytereader.__type__godot_internaldotnetdothttpdotHttp_t_bytereaderdotT_byteReader })), go.Go.asInterface((new go._internal.net.http.Http_t_errorreader.T_errorReader(_rres._err) : go._internal.net.http.Http_t_errorreader.T_errorReader), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_errorreaderdott_errorreader.__type__godot_internaldotnetdothttpdotHttp_t_errorreaderdotT_errorReader));
                                } else {
                                    (@:checkr _t ?? throw "null pointer dereference").body = go._internal.io.Io_multireader.multiReader(go.Go.asInterface((go.Go.setRef(({ _b : _rres._b } : go._internal.net.http.Http_t_bytereader.T_byteReader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_bytereaderdott_bytereader.__type__godot_internaldotnetdothttpdotHttp_t_bytereaderdotT_byteReader })) : go.Ref<go._internal.net.http.Http_t_bytereader.T_byteReader>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_bytereaderdott_bytereader.__type__godot_internaldotnetdothttpdotHttp_t_bytereaderdotT_byteReader })), (@:checkr _t ?? throw "null pointer dereference").body);
                                };
                            } else if (_rres._err != null) {
                                (@:checkr _t ?? throw "null pointer dereference").body = go.Go.asInterface((new go._internal.net.http.Http_t_errorreader.T_errorReader(_rres._err) : go._internal.net.http.Http_t_errorreader.T_errorReader), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_errorreaderdott_errorreader.__type__godot_internaldotnetdothttpdotHttp_t_errorreaderdotT_errorReader);
                            };
                        };
                    };
                } else if ({
                    if (__c__1 == null) {
                        __c__1 = (@:checkr _timer ?? throw "null pointer dereference").c;
                    };
                    __c__1 != null && __c__1.__isGet__(true);
                }) {
                    __select__ = false;
                    {
                        __c__1.__get__();
                        {
                            (@:checkr _t ?? throw "null pointer dereference").body = go._internal.io.Io_multireader.multiReader(go.Go.asInterface((new go._internal.net.http.Http_t_finishasyncbyteread.T_finishAsyncByteRead(_t) : go._internal.net.http.Http_t_finishasyncbyteread.T_finishAsyncByteRead), _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_finishasyncbytereaddott_finishasyncbyteread.__type__godot_internaldotnetdothttpdotHttp_t_finishasyncbytereaddotT_finishAsyncByteRead), (@:checkr _t ?? throw "null pointer dereference").body);
                            (@:checkr _t ?? throw "null pointer dereference").flushHeaders = true;
                        };
                    };
                };
                #if (sys || hxnodejs) Sys.sleep(0.01) #else null #end;
                go._internal.internal.Async.tick();
            };
            __c__0.__reset__();
__c__1.__reset__();
        };
    }
    @:keep
    @:tdfield
    static public function _shouldSendChunkedRequestBody( _t:go.Ref<go._internal.net.http.Http_t_transferwriter.T_transferWriter>):Bool {
        @:recv var _t:go.Ref<go._internal.net.http.Http_t_transferwriter.T_transferWriter> = _t;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L171"
        if ((((@:checkr _t ?? throw "null pointer dereference").contentLength >= (0i64 : go.GoInt64) : Bool) || ((@:checkr _t ?? throw "null pointer dereference").body == null) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L172"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L174"
        if ((@:checkr _t ?? throw "null pointer dereference").method == (("CONNECT" : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L175"
            return false;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L177"
        if (go._internal.net.http.Http__requestmethodusuallylacksbody._requestMethodUsuallyLacksBody((@:checkr _t ?? throw "null pointer dereference").method?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L181"
            _t._probeRequestBody();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L182"
            return (@:checkr _t ?? throw "null pointer dereference").body != null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L188"
        return true;
    }
}
