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
function _newTransferWriter(_r:go.AnyInterface):{ var _0 : go.Ref<go._internal.net.http.Http_t_transferwriter.T_transferWriter>; var _1 : go.Error; } {
        var _t = (null : go.Ref<go._internal.net.http.Http_t_transferwriter.T_transferWriter>), _err = (null : go.Error);
        _t = (go.Go.setRef((new go._internal.net.http.Http_t_transferwriter.T_transferWriter() : go._internal.net.http.Http_t_transferwriter.T_transferWriter), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_transferwriterdott_transferwriter.__type__godot_internaldotnetdothttpdotHttp_t_transferwriterdotT_transferWriter })) : go.Ref<go._internal.net.http.Http_t_transferwriter.T_transferWriter>);
        var _atLeastHTTP11 = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L81"
        {
            final __type__ = _r;
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest }))) {
                var _rr:go.Ref<go._internal.net.http.Http_request.Request> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_request.Request>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_request.Request>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_request.Request>) : __type__.__underlying__().value);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L83"
                if ((((@:checkr _rr ?? throw "null pointer dereference").contentLength != (0i64 : go.GoInt64)) && ((@:checkr _rr ?? throw "null pointer dereference").body == null) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L84"
                    return {
                        @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_transferwriter.T_transferWriter>; var _1 : go.Error; } = { _0 : null, _1 : go._internal.fmt.Fmt_errorf.errorf(("http: Request.ContentLength=%d with nil Body" : go.GoString), new go.AnyInterface((@:checkr _rr ?? throw "null pointer dereference").contentLength, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int64_kind)))) };
                        _t = __tmp__._0;
                        _err = __tmp__._1;
                        __tmp__;
                    };
                };
                (@:checkr _t ?? throw "null pointer dereference").method = go._internal.net.http.Http__valueordefault._valueOrDefault((@:checkr _rr ?? throw "null pointer dereference").method?.__copy__(), ("GET" : go.GoString))?.__copy__();
                (@:checkr _t ?? throw "null pointer dereference").close = (@:checkr _rr ?? throw "null pointer dereference").close;
                (@:checkr _t ?? throw "null pointer dereference").transferEncoding = (@:checkr _rr ?? throw "null pointer dereference").transferEncoding;
                (@:checkr _t ?? throw "null pointer dereference").header = (@:checkr _rr ?? throw "null pointer dereference").header;
                (@:checkr _t ?? throw "null pointer dereference").trailer = (@:checkr _rr ?? throw "null pointer dereference").trailer;
                (@:checkr _t ?? throw "null pointer dereference").body = (@:checkr _rr ?? throw "null pointer dereference").body;
                (@:checkr _t ?? throw "null pointer dereference").bodyCloser = (@:checkr _rr ?? throw "null pointer dereference").body;
                (@:checkr _t ?? throw "null pointer dereference").contentLength = _rr._outgoingLength();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L94"
                if (((((@:checkr _t ?? throw "null pointer dereference").contentLength < (0i64 : go.GoInt64) : Bool) && ((@:checkr _t ?? throw "null pointer dereference").transferEncoding.length) == ((0 : go.GoInt)) : Bool) && _t._shouldSendChunkedRequestBody() : Bool)) {
                    (@:checkr _t ?? throw "null pointer dereference").transferEncoding = (new go.Slice<go.GoString>(1, 1, ...[("chunked" : go.GoString)]).__setString__() : go.Slice<go.GoString>);
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L104"
                if ((((@:checkr _t ?? throw "null pointer dereference").contentLength != (0i64 : go.GoInt64)) && !go._internal.net.http.Http__isknowninmemoryreader._isKnownInMemoryReader((@:checkr _t ?? throw "null pointer dereference").body) : Bool)) {
                    (@:checkr _t ?? throw "null pointer dereference").flushHeaders = true;
                };
                _atLeastHTTP11 = true;
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsedotresponse.__type__godot_internaldotnetdothttpdotHttp_responsedotResponse }))) {
                var _rr:go.Ref<go._internal.net.http.Http_response.Response> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_response.Response>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_response.Response>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_response.Response>) : __type__.__underlying__().value);
                (@:checkr _t ?? throw "null pointer dereference").isResponse = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L111"
                if (({
                    final value = (@:checkr _rr ?? throw "null pointer dereference").request;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                })) {
                    (@:checkr _t ?? throw "null pointer dereference").method = (@:checkr (@:checkr _rr ?? throw "null pointer dereference").request ?? throw "null pointer dereference").method?.__copy__();
                };
                (@:checkr _t ?? throw "null pointer dereference").body = (@:checkr _rr ?? throw "null pointer dereference").body;
                (@:checkr _t ?? throw "null pointer dereference").bodyCloser = (@:checkr _rr ?? throw "null pointer dereference").body;
                (@:checkr _t ?? throw "null pointer dereference").contentLength = (@:checkr _rr ?? throw "null pointer dereference").contentLength;
                (@:checkr _t ?? throw "null pointer dereference").close = (@:checkr _rr ?? throw "null pointer dereference").close;
                (@:checkr _t ?? throw "null pointer dereference").transferEncoding = (@:checkr _rr ?? throw "null pointer dereference").transferEncoding;
                (@:checkr _t ?? throw "null pointer dereference").header = (@:checkr _rr ?? throw "null pointer dereference").header;
                (@:checkr _t ?? throw "null pointer dereference").trailer = (@:checkr _rr ?? throw "null pointer dereference").trailer;
                _atLeastHTTP11 = _rr.protoAtLeast((1 : go.GoInt), (1 : go.GoInt));
                (@:checkr _t ?? throw "null pointer dereference").responseToHEAD = go._internal.net.http.Http__noresponsebodyexpected._noResponseBodyExpected((@:checkr _t ?? throw "null pointer dereference").method?.__copy__());
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L126"
        if ((@:checkr _t ?? throw "null pointer dereference").responseToHEAD) {
            (@:checkr _t ?? throw "null pointer dereference").body = (null : go._internal.io.Io_reader.Reader);
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L128"
            if (go._internal.net.http.Http__chunked._chunked((@:checkr _t ?? throw "null pointer dereference").transferEncoding)) {
                (@:checkr _t ?? throw "null pointer dereference").contentLength = (-1i64 : go.GoInt64);
            };
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L132"
            if ((!_atLeastHTTP11 || ((@:checkr _t ?? throw "null pointer dereference").body == null) : Bool)) {
                (@:checkr _t ?? throw "null pointer dereference").transferEncoding = (null : go.Slice<go.GoString>);
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L135"
            if (go._internal.net.http.Http__chunked._chunked((@:checkr _t ?? throw "null pointer dereference").transferEncoding)) {
                (@:checkr _t ?? throw "null pointer dereference").contentLength = (-1i64 : go.GoInt64);
            } else if ((@:checkr _t ?? throw "null pointer dereference").body == null) {
                (@:checkr _t ?? throw "null pointer dereference").contentLength = (0i64 : go.GoInt64);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L143"
        if (!go._internal.net.http.Http__chunked._chunked((@:checkr _t ?? throw "null pointer dereference").transferEncoding)) {
            (@:checkr _t ?? throw "null pointer dereference").trailer = null;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L147"
        return {
            @:typeReturnStmt2 final __tmp__:{ var _0 : go.Ref<go._internal.net.http.Http_t_transferwriter.T_transferWriter>; var _1 : go.Error; } = { _0 : _t, _1 : (null : go.Error) };
            _t = __tmp__._0;
            _err = __tmp__._1;
            __tmp__;
        };
    }
