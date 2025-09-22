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
function newRequestWithContext(_ctx:go._internal.context.Context_context.Context, _method:go.GoString, _url:go.GoString, _body:go._internal.io.Io_reader.Reader):{ var _0 : go.Ref<go._internal.net.http.Http_request.Request>; var _1 : go.Error; } {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L865"
        if (_method == ((go.Go.str() : go.GoString))) {
            _method = ("GET" : go.GoString);
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L871"
        if (!go._internal.net.http.Http__validmethod._validMethod(_method?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L872"
            return { _0 : null, _1 : go._internal.fmt.Fmt_errorf.errorf(("net/http: invalid method %q" : go.GoString), new go.AnyInterface(_method, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L874"
        if (_ctx == null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L875"
            return { _0 : null, _1 : go._internal.errors.Errors_new_.new_(("net/http: nil Context" : go.GoString)) };
        };
        var __tmp__ = go._internal.net.url.Url_parse.parse(_url?.__copy__()), _u:go.Ref<go._internal.net.url.Url_url.URL> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L878"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L879"
            return { _0 : null, _1 : _err };
        };
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = _body;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), _internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser) : go._internal.io.Io_readcloser.ReadCloser), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.io.Io_readcloser.ReadCloser), _1 : false };
        }, _rc = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L882"
        if ((!_ok && (_body != null) : Bool)) {
            _rc = go._internal.io.Io_nopcloser.nopCloser(_body);
        };
        (@:checkr _u ?? throw "null pointer dereference").host = go._internal.net.http.Http__removeemptyport._removeEmptyPort((@:checkr _u ?? throw "null pointer dereference").host?.__copy__())?.__copy__();
        var _req = (go.Go.setRef(({ _ctx : _ctx, method : _method?.__copy__(), uRL : _u, proto : ("HTTP/1.1" : go.GoString), protoMajor : (1 : go.GoInt), protoMinor : (1 : go.GoInt), header : (({
            final x = new go.GoMap.GoStringMap<go.Slice<go.GoString>>();
            x.__defaultValue__ = () -> (null : go.Slice<go.GoString>);
            {};
            x;
        } : go.GoMap<go.GoString, go.Slice<go.GoString>>) : go._internal.net.http.Http_header.Header), body : _rc, host : (@:checkr _u ?? throw "null pointer dereference").host?.__copy__() } : go._internal.net.http.Http_request.Request), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest })) : go.Ref<go._internal.net.http.Http_request.Request>);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L898"
        if (_body != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L899"
            {
                final __type__ = _body;
                if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer }))) {
                    var _v:go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = __type__ == null ? (null : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>) : __type__.__underlying__().value);
                    (@:checkr _req ?? throw "null pointer dereference").contentLength = (_v.len() : go.GoInt64);
                    var _buf = _v.bytes();
                    (@:checkr _req ?? throw "null pointer dereference").getBody = function():{ var _0 : go._internal.io.Io_readcloser.ReadCloser; var _1 : go.Error; } {
                        var _r = go._internal.bytes.Bytes_newreader.newReader(_buf);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L905"
                        return { _0 : go._internal.io.Io_nopcloser.nopCloser(go.Go.asInterface(_r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_readerdotreader.__type__godot_internaldotbytesdotBytes_readerdotReader }))), _1 : (null : go.Error) };
                    };
                } else if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_readerdotreader.__type__godot_internaldotbytesdotBytes_readerdotReader }))) {
                    var _v:go.Ref<go._internal.bytes.Bytes_reader.Reader> = __type__ == null ? (null : go.Ref<go._internal.bytes.Bytes_reader.Reader>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.bytes.Bytes_reader.Reader>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.bytes.Bytes_reader.Reader>) : __type__.__underlying__().value);
                    (@:checkr _req ?? throw "null pointer dereference").contentLength = (_v.len() : go.GoInt64);
                    var _snapshot = ((_v : go._internal.bytes.Bytes_reader.Reader)?.__copy__() : go._internal.bytes.Bytes_reader.Reader);
                    (@:checkr _req ?? throw "null pointer dereference").getBody = function():{ var _0 : go._internal.io.Io_readcloser.ReadCloser; var _1 : go.Error; } {
                        var _r = (_snapshot?.__copy__() : go._internal.bytes.Bytes_reader.Reader);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L912"
                        return { _0 : go._internal.io.Io_nopcloser.nopCloser(go.Go.asInterface((go.Go.setRef(_r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_readerdotreader.__type__godot_internaldotbytesdotBytes_readerdotReader })) : go.Ref<go._internal.bytes.Bytes_reader.Reader>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_readerdotreader.__type__godot_internaldotbytesdotBytes_readerdotReader }))), _1 : (null : go.Error) };
                    };
                } else if (go.Go.typeEquals(({
                    final __t__ = __type__;
                    if (__t__ == null) {
                        new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader)).__setNil__();
                    } else {
                        new go.AnyInterface(__t__, __t__.__underlying__().type);
                    };
                }), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_readerdotreader.__type__godot_internaldotstringsdotStrings_readerdotReader }))) {
                    var _v:go.Ref<go._internal.strings.Strings_reader.Reader> = __type__ == null ? (null : go.Ref<go._internal.strings.Strings_reader.Reader>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.strings.Strings_reader.Reader>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.strings.Strings_reader.Reader>) : __type__.__underlying__().value);
                    (@:checkr _req ?? throw "null pointer dereference").contentLength = (_v.len() : go.GoInt64);
                    var _snapshot = ((_v : go._internal.strings.Strings_reader.Reader)?.__copy__() : go._internal.strings.Strings_reader.Reader);
                    (@:checkr _req ?? throw "null pointer dereference").getBody = function():{ var _0 : go._internal.io.Io_readcloser.ReadCloser; var _1 : go.Error; } {
                        var _r = (_snapshot?.__copy__() : go._internal.strings.Strings_reader.Reader);
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L919"
                        return { _0 : go._internal.io.Io_nopcloser.nopCloser(go.Go.asInterface((go.Go.setRef(_r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_readerdotreader.__type__godot_internaldotstringsdotStrings_readerdotReader })) : go.Ref<go._internal.strings.Strings_reader.Reader>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotstringsdotstrings_readerdotreader.__type__godot_internaldotstringsdotStrings_readerdotReader }))), _1 : (null : go.Error) };
                    };
                } else {
                    var _v:go._internal.io.Io_reader.Reader = __type__ == null ? (null : go._internal.io.Io_reader.Reader) : cast __type__;
                };
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L936"
            if ((((@:checkr _req ?? throw "null pointer dereference").getBody != null) && ((@:checkr _req ?? throw "null pointer dereference").contentLength == (0i64 : go.GoInt64)) : Bool)) {
                (@:checkr _req ?? throw "null pointer dereference").body = go.Go.asInterface(go._internal.net.http.Http_nobody.noBody, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_nobodydott_nobody.__type__godot_internaldotnetdothttpdotHttp_t_nobodydotT_noBody);
                (@:checkr _req ?? throw "null pointer dereference").getBody = function():{ var _0 : go._internal.io.Io_readcloser.ReadCloser; var _1 : go.Error; } {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L938"
                    return { _0 : go.Go.asInterface(go._internal.net.http.Http_nobody.noBody, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_nobodydott_nobody.__type__godot_internaldotnetdothttpdotHttp_t_nobodydotT_noBody), _1 : (null : go.Error) };
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/request.go#L942"
        return { _0 : _req, _1 : (null : go.Error) };
    }
