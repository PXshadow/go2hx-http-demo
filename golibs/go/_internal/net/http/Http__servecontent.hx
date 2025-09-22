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
function _serveContent(_w:go._internal.net.http.Http_responsewriter.ResponseWriter, _r:go.Ref<go._internal.net.http.Http_request.Request>, _name:go.GoString, _modtime:go._internal.time.Time_time.Time, _sizeFunc:() -> { var _0 : go.GoInt64; var _1 : go.Error; }, _content:go._internal.io.Io_readseeker.ReadSeeker):Void {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L224"
            go._internal.net.http.Http__setlastmodified._setLastModified(_w, _modtime?.__copy__());
            var __tmp__ = go._internal.net.http.Http__checkpreconditions._checkPreconditions(_w, _r, _modtime?.__copy__()), _done:Bool = __tmp__._0, _rangeReq:go.GoString = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L226"
            if (_done) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L227"
                return;
            };
            var _code = (200 : go.GoInt);
            var __tmp__ = (_w.header() != null && _w.header().__exists__(("Content-Type" : go.GoString)) ? { _0 : _w.header()[("Content-Type" : go.GoString)], _1 : true } : { _0 : (null : go.Slice<go.GoString>), _1 : false }), _ctypes:go.Slice<go.GoString> = __tmp__._0, _haveType:Bool = __tmp__._1;
            var _ctype:go.GoString = ("" : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L236"
            if (!_haveType) {
                _ctype = go._internal.mime.Mime_typebyextension.typeByExtension(go._internal.path.filepath.Filepath_ext.ext(_name?.__copy__())?.__copy__())?.__copy__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L238"
                if (_ctype == ((go.Go.str() : go.GoString))) {
                    var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(512, 512).__setNumber32__();
                    var __tmp__ = go._internal.io.Io_readfull.readFull(_content, (_buf.__slice__(0) : go.Slice<go.GoUInt8>)), _n:go.GoInt = __tmp__._0, __12:go.Error = __tmp__._1;
                    _ctype = go._internal.net.http.Http_detectcontenttype.detectContentType((_buf.__slice__(0, _n) : go.Slice<go.GoUInt8>))?.__copy__();
                    var __tmp__ = _content.seek((0i64 : go.GoInt64), (0 : go.GoInt)), __13:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L244"
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L245"
                        go._internal.net.http.Http_error.error(_w, ("seeker can\'t seek" : go.GoString), (500 : go.GoInt));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L246"
                        return;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L249"
                _w.header().set(("Content-Type" : go.GoString), _ctype?.__copy__());
            } else if (((_ctypes.length) > (0 : go.GoInt) : Bool)) {
                _ctype = _ctypes[(0 : go.GoInt)]?.__copy__();
            };
            var __tmp__ = _sizeFunc(), _size:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L255"
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L256"
                go._internal.net.http.Http_error.error(_w, _err.error()?.__copy__(), (500 : go.GoInt));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L257"
                return;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L259"
            if ((_size < (0i64 : go.GoInt64) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L261"
                go._internal.net.http.Http_error.error(_w, ("negative content size computed" : go.GoString), (500 : go.GoInt));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L262"
                return;
            };
            var _sendSize = (_size : go.GoInt64);
            var _sendContent:go._internal.io.Io_reader.Reader = _content;
            var __tmp__ = go._internal.net.http.Http__parserange._parseRange(_rangeReq?.__copy__(), _size), _ranges:go.Slice<go._internal.net.http.Http_t_httprange.T_httpRange> = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L269"
            {
                var __switchIndex__ = -1;
                var __run__ = true;
                while (__run__) {
                    __run__ = false;
                    {
                        final __value__ = _err;
                        if (__switchIndex__ == 0 || (__switchIndex__ == -1 && (__value__ == null))) {
                            break;
                        } else if (__switchIndex__ == 1 || (__switchIndex__ == -1 && (({
                            final __t__ = __value__;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        }) == ({
                            final __t__ = go._internal.net.http.Http__errnooverlap._errNoOverlap;
                            if (__t__ == null) {
                                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
                            } else {
                                new go.AnyInterface(__t__, __t__.__underlying__().type);
                            };
                        })))) {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L272"
                            if (_size == ((0i64 : go.GoInt64))) {
                                _ranges = (null : go.Slice<go._internal.net.http.Http_t_httprange.T_httpRange>);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L278"
                                break;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L280"
                            _w.header().set(("Content-Range" : go.GoString), go._internal.fmt.Fmt_sprintf.sprintf(("bytes */%d" : go.GoString), new go.AnyInterface(_size, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int64_kind))))?.__copy__());
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L281"
                            @:fallthrough {
                                __switchIndex__ = 2;
                                __run__ = true;
                                continue;
                            };
                            break;
                        } else {
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L283"
                            go._internal.net.http.Http_error.error(_w, _err.error()?.__copy__(), (416 : go.GoInt));
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L284"
                            return;
                            break;
                        };
                    };
                    break;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L287"
            if ((go._internal.net.http.Http__sumrangessize._sumRangesSize(_ranges) > _size : Bool)) {
                _ranges = (null : go.Slice<go._internal.net.http.Http_t_httprange.T_httpRange>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L294"
            if ((_ranges.length) == ((1 : go.GoInt))) {
                var _ra = (_ranges[(0 : go.GoInt)] : go._internal.net.http.Http_t_httprange.T_httpRange);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L308"
                {
                    var __tmp__ = _content.seek(_ra._start, (0 : go.GoInt)), __12:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L309"
                        go._internal.net.http.Http_error.error(_w, _err.error()?.__copy__(), (416 : go.GoInt));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L310"
                        return;
                    };
                };
                _sendSize = _ra._length;
                _code = (206 : go.GoInt);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L314"
                _w.header().set(("Content-Range" : go.GoString), _ra._contentRange(_size)?.__copy__());
            } else if (((_ranges.length) > (1 : go.GoInt) : Bool)) {
                _sendSize = go._internal.net.http.Http__rangesmimesize._rangesMIMESize(_ranges, _ctype?.__copy__(), _size);
                _code = (206 : go.GoInt);
                var __tmp__ = go._internal.io.Io_pipe.pipe(), _pr:go.Ref<go._internal.io.Io_pipereader.PipeReader> = __tmp__._0, _pw:go.Ref<go._internal.io.Io_pipewriter.PipeWriter> = __tmp__._1;
                var _mw = go._internal.mime.multipart.Multipart_newwriter.newWriter(go.Go.asInterface(_pw, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_pipewriterdotpipewriter.__type__godot_internaldotiodotIo_pipewriterdotPipeWriter })));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L321"
                _w.header().set(("Content-Type" : go.GoString), (("multipart/byteranges; boundary=" : go.GoString) + _mw.boundary()?.__copy__() : go.GoString)?.__copy__());
                _sendContent = go.Go.asInterface(_pr, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_pipereaderdotpipereader.__type__godot_internaldotiodotIo_pipereaderdotPipeReader }));
                {
                    final __f__ = _pr.close;
                    __deferstack__.unshift({ ran : false, f : () -> __f__() });
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L324"
                go.Go.routine(() -> ({
                    var a = function():Void {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L325"
                        if (_ranges != null) for (__12 => _ra in _ranges) {
                            var __tmp__ = _mw.createPart(_ra._mimeHeader(_ctype?.__copy__(), _size)), _part:go._internal.io.Io_writer.Writer = __tmp__._0, _err:go.Error = __tmp__._1;
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L327"
                            if (_err != null) {
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L328"
                                _pw.closeWithError(_err);
                                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L329"
                                return;
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L331"
                            {
                                var __tmp__ = _content.seek(_ra._start, (0 : go.GoInt)), __13:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                                if (_err != null) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L332"
                                    _pw.closeWithError(_err);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L333"
                                    return;
                                };
                            };
                            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L335"
                            {
                                var __tmp__ = go._internal.io.Io_copyn.copyN(_part, _content, _ra._length), __14:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                                if (_err != null) {
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L336"
                                    _pw.closeWithError(_err);
                                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L337"
                                    return;
                                };
                            };
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L340"
                        _mw.close();
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L341"
                        _pw.close();
                    };
                    a();
                }));
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L345"
            _w.header().set(("Accept-Ranges" : go.GoString), ("bytes" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L346"
            if (_w.header().get(("Content-Encoding" : go.GoString)) == ((go.Go.str() : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L347"
                _w.header().set(("Content-Length" : go.GoString), go._internal.strconv.Strconv_formatint.formatInt(_sendSize, (10 : go.GoInt))?.__copy__());
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L350"
            _w.writeHeader(_code);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L352"
            if ((@:checkr _r ?? throw "null pointer dereference").method != (("HEAD" : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L353"
                go._internal.io.Io_copyn.copyN(_w, _sendContent, _sendSize);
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
