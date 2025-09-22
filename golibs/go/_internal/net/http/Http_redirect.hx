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
function redirect(_w:go._internal.net.http.Http_responsewriter.ResponseWriter, _r:go.Ref<go._internal.net.http.Http_request.Request>, _url:go.GoString, _code:go.GoInt):Void {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2197"
        {
            var __tmp__ = go._internal.net.url.Url_parse.parse(_url?.__copy__()), _u:go.Ref<go._internal.net.url.Url_url.URL> = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err == null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2203"
                if ((((@:checkr _u ?? throw "null pointer dereference").scheme == (go.Go.str() : go.GoString)) && ((@:checkr _u ?? throw "null pointer dereference").host == (go.Go.str() : go.GoString)) : Bool)) {
                    var _oldpath = ((@:checkr (@:checkr _r ?? throw "null pointer dereference").uRL ?? throw "null pointer dereference").path?.__copy__() : go.GoString);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2205"
                    if (_oldpath == ((go.Go.str() : go.GoString))) {
                        _oldpath = ("/" : go.GoString);
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2210"
                    if (((_url == (go.Go.str() : go.GoString)) || (_url[(0 : go.GoInt)] != (47 : go.GoUInt8)) : Bool)) {
                        var __tmp__ = go._internal.path.Path_split.split(_oldpath?.__copy__()), _olddir:go.GoString = __tmp__._0, __12:go.GoString = __tmp__._1;
                        _url = (_olddir + _url?.__copy__() : go.GoString)?.__copy__();
                    };
                    var _query:go.GoString = ("" : go.GoString);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2217"
                    {
                        var _i = (go._internal.strings.Strings_index.index(_url?.__copy__(), ("?" : go.GoString)) : go.GoInt);
                        if (_i != ((-1 : go.GoInt))) {
                            {
                                final __tmp__0 = (_url.__slice__(0, _i) : go.GoString)?.__copy__();
                                final __tmp__1 = (_url.__slice__(_i) : go.GoString)?.__copy__();
                                _url = @:binopAssign __tmp__0;
                                _query = @:binopAssign __tmp__1;
                            };
                        };
                    };
                    var _trailing = (go._internal.strings.Strings_hassuffix.hasSuffix(_url?.__copy__(), ("/" : go.GoString)) : Bool);
                    _url = go._internal.path.Path_clean.clean(_url?.__copy__())?.__copy__();
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2224"
                    if ((_trailing && !go._internal.strings.Strings_hassuffix.hasSuffix(_url?.__copy__(), ("/" : go.GoString)) : Bool)) {
                        _url = (_url + (("/" : go.GoString))?.__copy__() : go.GoString);
                    };
                    _url = (_url + (_query)?.__copy__() : go.GoString);
                };
            };
        };
        var _h = (_w.header() : go._internal.net.http.Http_header.Header);
        var __tmp__ = (_h != null && _h.__exists__(("Content-Type" : go.GoString)) ? { _0 : _h[("Content-Type" : go.GoString)], _1 : true } : { _0 : (null : go.Slice<go.GoString>), _1 : false }), __12:go.Slice<go.GoString> = __tmp__._0, _hadCT:Bool = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2238"
        _h.set(("Location" : go.GoString), go._internal.net.http.Http__hexescapenonascii._hexEscapeNonASCII(_url?.__copy__())?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2239"
        if ((!_hadCT && ((((@:checkr _r ?? throw "null pointer dereference").method == ("GET" : go.GoString)) || ((@:checkr _r ?? throw "null pointer dereference").method == ("HEAD" : go.GoString)) : Bool)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2240"
            _h.set(("Content-Type" : go.GoString), ("text/html; charset=utf-8" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2242"
        _w.writeHeader(_code);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2245"
        if ((!_hadCT && ((@:checkr _r ?? throw "null pointer dereference").method == ("GET" : go.GoString)) : Bool)) {
            var _body = (((((("<a href=\"" : go.GoString) + go._internal.net.http.Http__htmlescape._htmlEscape(_url?.__copy__())?.__copy__() : go.GoString) + ("\">" : go.GoString)?.__copy__() : go.GoString) + go._internal.net.http.Http_statustext.statusText(_code)?.__copy__() : go.GoString) + ("</a>.\n" : go.GoString)?.__copy__() : go.GoString)?.__copy__() : go.GoString);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/server.go#L2247"
            go._internal.fmt.Fmt_fprintln.fprintln(_w, new go.AnyInterface(_body, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
        };
    }
