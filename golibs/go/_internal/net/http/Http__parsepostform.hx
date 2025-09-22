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
function _parsePostForm(_r:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go._internal.net.url.Url_values.Values; var _1 : go.Error; } {
        var _vs = (null : go._internal.net.url.Url_values.Values), _err = (null : go.Error);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1218"
        if ((@:checkr _r ?? throw "null pointer dereference").body == null) {
            _err = go._internal.errors.Errors_new_.new_(("missing form body" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1220"
            return { _0 : _vs, _1 : _err };
        };
        var _ct = ((@:checkr _r ?? throw "null pointer dereference").header.get(("Content-Type" : go.GoString))?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1225"
        if (_ct == ((go.Go.str() : go.GoString))) {
            _ct = ("application/octet-stream" : go.GoString);
        };
        {
            var __tmp__ = go._internal.mime.Mime_parsemediatype.parseMediaType(_ct?.__copy__());
            _ct = @:tmpset0 __tmp__._0?.__copy__();
            _err = @:tmpset0 __tmp__._2;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1229"
        {
            var __switchIndex__ = -1;
            var __run__ = true;
            while (__run__) {
                __run__ = false;
                if (_ct == (("application/x-www-form-urlencoded" : go.GoString))) {
                    var _reader:go._internal.io.Io_reader.Reader = (@:checkr _r ?? throw "null pointer dereference").body;
                    var _maxFormSize = ((9223372036854775807i64 : go.GoInt64) : go.GoInt64);
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1233"
                    {
                        var __tmp__ = @:castTranslate try {
                            { _0 : (go.Go.typeAssert(({
                                final __t__ = (@:checkr _r ?? throw "null pointer dereference").body;
                                if (__t__ == null) {
                                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser)).__setNil__();
                                } else {
                                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                                };
                            }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_maxbytesreaderdott_maxbytesreader.__type__godot_internaldotnetdothttpdotHttp_t_maxbytesreaderdotT_maxBytesReader })) : go.Ref<go._internal.net.http.Http_t_maxbytesreader.T_maxBytesReader>), _1 : true };
                        } catch(__exception__) {
                            { _0 : (null : go.Ref<go._internal.net.http.Http_t_maxbytesreader.T_maxBytesReader>), _1 : false };
                        }, __12 = __tmp__._0, _ok = __tmp__._1;
                        if (!_ok) {
                            _maxFormSize = (10485760i64 : go.GoInt64);
                            _reader = go._internal.io.Io_limitreader.limitReader((@:checkr _r ?? throw "null pointer dereference").body, (_maxFormSize + (1i64 : go.GoInt64) : go.GoInt64));
                        };
                    };
                    var __tmp__ = go._internal.io.Io_readall.readAll(_reader), _b:go.Slice<go.GoUInt8> = __tmp__._0, _e:go.Error = __tmp__._1;
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1238"
                    if (_e != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1239"
                        if (_err == null) {
                            _err = _e;
                        };
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1242"
                        break;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1244"
                    if (((_b.length : go.GoInt64) > _maxFormSize : Bool)) {
                        _err = go._internal.errors.Errors_new_.new_(("http: POST too large" : go.GoString));
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1246"
                        return { _0 : _vs, _1 : _err };
                    };
                    {
                        var __tmp__ = go._internal.net.url.Url_parsequery.parseQuery((_b : go.GoString)?.__copy__());
                        _vs = @:tmpset0 __tmp__._0;
                        _e = @:tmpset0 __tmp__._1;
                    };
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1249"
                    if (_err == null) {
                        _err = _e;
                    };
                    break;
                } else if (_ct == (("multipart/form-data" : go.GoString))) {
                    break;
                };
                break;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L1260"
        return { _0 : _vs, _1 : _err };
    }
