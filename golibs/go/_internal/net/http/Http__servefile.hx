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
function _serveFile(_w:go._internal.net.http.Http_responsewriter.ResponseWriter, _r:go.Ref<go._internal.net.http.Http_request.Request>, _fs:go._internal.net.http.Http_filesystem.FileSystem, _name:go.GoString, _redirect:Bool):Void {
        var __deferstack__:Array<{ var ran : Bool; var f : Void -> Void; }> = [];
        try {
            {};
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L609"
            if (go._internal.strings.Strings_hassuffix.hasSuffix((@:checkr (@:checkr _r ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").path?.__copy__(), ("/index.html" : go.GoString))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L610"
                go._internal.net.http.Http__localredirect._localRedirect(_w, _r, ("./" : go.GoString));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L611"
                return;
            };
            var __tmp__ = _fs.open(_name?.__copy__()), _f:go._internal.net.http.Http_file.File = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L615"
            if (_err != null) {
                var __tmp__ = go._internal.net.http.Http__tohttperror._toHTTPError(_err), _msg:go.GoString = __tmp__._0, _code:go.GoInt = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L617"
                go._internal.net.http.Http_error.error(_w, _msg?.__copy__(), _code);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L618"
                return;
            };
            {
                final __f__ = _f.close;
                __deferstack__.unshift({ ran : false, f : () -> __f__() });
            };
            var __tmp__ = _f.stat(), _d:go._internal.io.fs.Fs_fileinfo.FileInfo = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L623"
            if (_err != null) {
                var __tmp__ = go._internal.net.http.Http__tohttperror._toHTTPError(_err), _msg:go.GoString = __tmp__._0, _code:go.GoInt = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L625"
                go._internal.net.http.Http_error.error(_w, _msg?.__copy__(), _code);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L626"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L629"
            if (_redirect) {
                var _url = ((@:checkr (@:checkr _r ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").path?.__copy__() : go.GoString);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L633"
                if (_d.isDir()) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L634"
                    if (_url[((_url.length) - (1 : go.GoInt) : go.GoInt)] != ((47 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L635"
                        go._internal.net.http.Http__localredirect._localRedirect(_w, _r, (go._internal.path.Path_base.base(_url?.__copy__()) + ("/" : go.GoString)?.__copy__() : go.GoString)?.__copy__());
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L636"
                        {
                            for (defer in __deferstack__) {
                                if (defer.ran) continue;
                                defer.ran = true;
                                defer.f();
                            };
                            return;
                        };
                    };
                } else {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L639"
                    if (_url[((_url.length) - (1 : go.GoInt) : go.GoInt)] == ((47 : go.GoUInt8))) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L640"
                        go._internal.net.http.Http__localredirect._localRedirect(_w, _r, (("../" : go.GoString) + go._internal.path.Path_base.base(_url?.__copy__())?.__copy__() : go.GoString)?.__copy__());
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L641"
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
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L646"
            if (_d.isDir()) {
                var _url = ((@:checkr (@:checkr _r ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").path?.__copy__() : go.GoString);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L649"
                if (((_url == (go.Go.str() : go.GoString)) || (_url[((_url.length) - (1 : go.GoInt) : go.GoInt)] != (47 : go.GoUInt8)) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L650"
                    go._internal.net.http.Http__localredirect._localRedirect(_w, _r, (go._internal.path.Path_base.base(_url?.__copy__()) + ("/" : go.GoString)?.__copy__() : go.GoString)?.__copy__());
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L651"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return;
                    };
                };
                var _index = ((go._internal.strings.Strings_trimsuffix.trimSuffix(_name?.__copy__(), ("/" : go.GoString)) + ("/index.html" : go.GoString)?.__copy__() : go.GoString)?.__copy__() : go.GoString);
                var __tmp__ = _fs.open(_index?.__copy__()), _ff:go._internal.net.http.Http_file.File = __tmp__._0, _err:go.Error = __tmp__._1;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L657"
                if (_err == null) {
                    {
                        final __f__ = _ff.close;
                        __deferstack__.unshift({ ran : false, f : () -> __f__() });
                    };
                    var __tmp__ = _ff.stat(), _dd:go._internal.io.fs.Fs_fileinfo.FileInfo = __tmp__._0, _err:go.Error = __tmp__._1;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L660"
                    if (_err == null) {
                        _d = _dd;
                        _f = _ff;
                    };
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L668"
            if (_d.isDir()) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L669"
                if (go._internal.net.http.Http__checkifmodifiedsince._checkIfModifiedSince(_r, _d.modTime()?.__copy__()) == ((2 : go._internal.net.http.Http_t_condresult.T_condResult))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L670"
                    go._internal.net.http.Http__writenotmodified._writeNotModified(_w);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L671"
                    {
                        for (defer in __deferstack__) {
                            if (defer.ran) continue;
                            defer.ran = true;
                            defer.f();
                        };
                        return;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L673"
                go._internal.net.http.Http__setlastmodified._setLastModified(_w, _d.modTime()?.__copy__());
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L674"
                go._internal.net.http.Http__dirlist._dirList(_w, _r, _f);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L675"
                {
                    for (defer in __deferstack__) {
                        if (defer.ran) continue;
                        defer.ran = true;
                        defer.f();
                    };
                    return;
                };
            };
            var _sizeFunc = (function():{ var _0 : go.GoInt64; var _1 : go.Error; } {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L679"
                return { _0 : _d.size(), _1 : (null : go.Error) };
            } : () -> { var _0 : go.GoInt64; var _1 : go.Error; });
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/fs.go#L680"
            go._internal.net.http.Http__servecontent._serveContent(_w, _r, _d.name()?.__copy__(), _d.modTime()?.__copy__(), _sizeFunc, _f);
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
