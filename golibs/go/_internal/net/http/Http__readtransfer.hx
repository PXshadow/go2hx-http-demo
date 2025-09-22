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
function _readTransfer(_msg:go.AnyInterface, _r:go.Ref<go._internal.bufio.Bufio_reader.Reader>):go.Error {
        var _err = (null : go.Error);
        var _t = (go.Go.setRef(({ requestMethod : ("GET" : go.GoString) } : go._internal.net.http.Http_t_transferreader.T_transferReader), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_transferreaderdott_transferreader.__type__godot_internaldotnetdothttpdotHttp_t_transferreaderdotT_transferReader })) : go.Ref<go._internal.net.http.Http_t_transferreader.T_transferReader>);
        var _isResponse = (false : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L491"
        {
            final __type__ = _msg;
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsedotresponse.__type__godot_internaldotnetdothttpdotHttp_responsedotResponse }))) {
                var _rr:go.Ref<go._internal.net.http.Http_response.Response> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_response.Response>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_response.Response>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_response.Response>) : __type__.__underlying__().value);
                (@:checkr _t ?? throw "null pointer dereference").header = (@:checkr _rr ?? throw "null pointer dereference").header;
                (@:checkr _t ?? throw "null pointer dereference").statusCode = (@:checkr _rr ?? throw "null pointer dereference").statusCode;
                (@:checkr _t ?? throw "null pointer dereference").protoMajor = (@:checkr _rr ?? throw "null pointer dereference").protoMajor;
                (@:checkr _t ?? throw "null pointer dereference").protoMinor = (@:checkr _rr ?? throw "null pointer dereference").protoMinor;
                (@:checkr _t ?? throw "null pointer dereference").close = go._internal.net.http.Http__shouldclose._shouldClose((@:checkr _t ?? throw "null pointer dereference").protoMajor, (@:checkr _t ?? throw "null pointer dereference").protoMinor, (@:checkr _t ?? throw "null pointer dereference").header, true);
                _isResponse = true;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L499"
                if (({
                    final value = (@:checkr _rr ?? throw "null pointer dereference").request;
                    (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
                })) {
                    (@:checkr _t ?? throw "null pointer dereference").requestMethod = (@:checkr (@:checkr _rr ?? throw "null pointer dereference").request ?? throw "null pointer dereference").method?.__copy__();
                };
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest }))) {
                var _rr:go.Ref<go._internal.net.http.Http_request.Request> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_request.Request>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_request.Request>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_request.Request>) : __type__.__underlying__().value);
                (@:checkr _t ?? throw "null pointer dereference").header = (@:checkr _rr ?? throw "null pointer dereference").header;
                (@:checkr _t ?? throw "null pointer dereference").requestMethod = (@:checkr _rr ?? throw "null pointer dereference").method?.__copy__();
                (@:checkr _t ?? throw "null pointer dereference").protoMajor = (@:checkr _rr ?? throw "null pointer dereference").protoMajor;
                (@:checkr _t ?? throw "null pointer dereference").protoMinor = (@:checkr _rr ?? throw "null pointer dereference").protoMinor;
                (@:checkr _t ?? throw "null pointer dereference").statusCode = (200 : go.GoInt);
                (@:checkr _t ?? throw "null pointer dereference").close = (@:checkr _rr ?? throw "null pointer dereference").close;
            } else {
                var _rr:go.AnyInterface = __type__?.__underlying__();
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L512"
                throw new go.AnyInterface(("unexpected type" : go.GoString), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L516"
        if ((((@:checkr _t ?? throw "null pointer dereference").protoMajor == (0 : go.GoInt)) && ((@:checkr _t ?? throw "null pointer dereference").protoMinor == (0 : go.GoInt)) : Bool)) {
            {
                final __tmp__0 = (1 : go.GoInt);
                final __tmp__1 = (1 : go.GoInt);
                (@:checkr _t ?? throw "null pointer dereference").protoMajor = @:binopAssign __tmp__0;
                (@:checkr _t ?? throw "null pointer dereference").protoMinor = @:binopAssign __tmp__1;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L521"
        {
            var _err = (_t._parseTransferEncoding() : go.Error);
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L522"
                return _err;
            };
        };
        var __tmp__ = go._internal.net.http.Http__fixlength._fixLength(_isResponse, (@:checkr _t ?? throw "null pointer dereference").statusCode, (@:checkr _t ?? throw "null pointer dereference").requestMethod?.__copy__(), (@:checkr _t ?? throw "null pointer dereference").header, (@:checkr _t ?? throw "null pointer dereference").chunked), _realLength:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L526"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L527"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L529"
        if ((_isResponse && ((@:checkr _t ?? throw "null pointer dereference").requestMethod == ("HEAD" : go.GoString)) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L530"
            {
                var __tmp__ = go._internal.net.http.Http__parsecontentlength._parseContentLength((@:checkr _t ?? throw "null pointer dereference").header._get(("Content-Length" : go.GoString))?.__copy__()), _n:go.GoInt64 = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L531"
                    return _err;
                } else {
                    (@:checkr _t ?? throw "null pointer dereference").contentLength = _n;
                };
            };
        } else {
            (@:checkr _t ?? throw "null pointer dereference").contentLength = _realLength;
        };
        {
            var __tmp__ = go._internal.net.http.Http__fixtrailer._fixTrailer((@:checkr _t ?? throw "null pointer dereference").header, (@:checkr _t ?? throw "null pointer dereference").chunked);
            (@:checkr _t ?? throw "null pointer dereference").trailer = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L541"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L542"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L548"
        {
            final __type__ = _msg;
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsedotresponse.__type__godot_internaldotnetdothttpdotHttp_responsedotResponse }))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L550"
                if (((_realLength == ((-1i64 : go.GoInt64)) && !(@:checkr _t ?? throw "null pointer dereference").chunked : Bool) && go._internal.net.http.Http__bodyallowedforstatus._bodyAllowedForStatus((@:checkr _t ?? throw "null pointer dereference").statusCode) : Bool)) {
                    (@:checkr _t ?? throw "null pointer dereference").close = true;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L558"
        if ((@:checkr _t ?? throw "null pointer dereference").chunked) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L560"
            if ((_isResponse && ((go._internal.net.http.Http__noresponsebodyexpected._noResponseBodyExpected((@:checkr _t ?? throw "null pointer dereference").requestMethod?.__copy__()) || !go._internal.net.http.Http__bodyallowedforstatus._bodyAllowedForStatus((@:checkr _t ?? throw "null pointer dereference").statusCode) : Bool)) : Bool)) {
                (@:checkr _t ?? throw "null pointer dereference").body = go.Go.asInterface(go._internal.net.http.Http_nobody.noBody, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_nobodydott_nobody.__type__godot_internaldotnetdothttpdotHttp_t_nobodydotT_noBody);
            } else {
                (@:checkr _t ?? throw "null pointer dereference").body = go.Go.asInterface((go.Go.setRef(({ _src : go._internal.net.http.internal.Internal_newchunkedreader.newChunkedReader(go.Go.asInterface(_r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader }))), _hdr : _msg, _r : _r, _closing : (@:checkr _t ?? throw "null pointer dereference").close } : go._internal.net.http.Http_t_body.T_body), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_bodydott_body.__type__godot_internaldotnetdothttpdotHttp_t_bodydotT_body })) : go.Ref<go._internal.net.http.Http_t_body.T_body>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_bodydott_body.__type__godot_internaldotnetdothttpdotHttp_t_bodydotT_body }));
            };
        } else if (_realLength == ((0i64 : go.GoInt64))) {
            (@:checkr _t ?? throw "null pointer dereference").body = go.Go.asInterface(go._internal.net.http.Http_nobody.noBody, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_nobodydott_nobody.__type__godot_internaldotnetdothttpdotHttp_t_nobodydotT_noBody);
        } else if ((_realLength > (0i64 : go.GoInt64) : Bool)) {
            (@:checkr _t ?? throw "null pointer dereference").body = go.Go.asInterface((go.Go.setRef(({ _src : go._internal.io.Io_limitreader.limitReader(go.Go.asInterface(_r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader })), _realLength), _closing : (@:checkr _t ?? throw "null pointer dereference").close } : go._internal.net.http.Http_t_body.T_body), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_bodydott_body.__type__godot_internaldotnetdothttpdotHttp_t_bodydotT_body })) : go.Ref<go._internal.net.http.Http_t_body.T_body>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_bodydott_body.__type__godot_internaldotnetdothttpdotHttp_t_bodydotT_body }));
        } else {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L571"
            if ((@:checkr _t ?? throw "null pointer dereference").close) {
                (@:checkr _t ?? throw "null pointer dereference").body = go.Go.asInterface((go.Go.setRef(({ _src : go.Go.asInterface(_r, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader })), _closing : (@:checkr _t ?? throw "null pointer dereference").close } : go._internal.net.http.Http_t_body.T_body), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_bodydott_body.__type__godot_internaldotnetdothttpdotHttp_t_bodydotT_body })) : go.Ref<go._internal.net.http.Http_t_body.T_body>), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_bodydott_body.__type__godot_internaldotnetdothttpdotHttp_t_bodydotT_body }));
            } else {
                (@:checkr _t ?? throw "null pointer dereference").body = go.Go.asInterface(go._internal.net.http.Http_nobody.noBody, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_nobodydott_nobody.__type__godot_internaldotnetdothttpdotHttp_t_nobodydotT_noBody);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L581"
        {
            final __type__ = _msg;
            if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest }))) {
                var _rr:go.Ref<go._internal.net.http.Http_request.Request> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_request.Request>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_request.Request>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_request.Request>) : __type__.__underlying__().value);
                (@:checkr _rr ?? throw "null pointer dereference").body = (@:checkr _t ?? throw "null pointer dereference").body;
                (@:checkr _rr ?? throw "null pointer dereference").contentLength = (@:checkr _t ?? throw "null pointer dereference").contentLength;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L585"
                if ((@:checkr _t ?? throw "null pointer dereference").chunked) {
                    (@:checkr _rr ?? throw "null pointer dereference").transferEncoding = (new go.Slice<go.GoString>(1, 1, ...[("chunked" : go.GoString)]).__setString__() : go.Slice<go.GoString>);
                };
                (@:checkr _rr ?? throw "null pointer dereference").close = (@:checkr _t ?? throw "null pointer dereference").close;
                (@:checkr _rr ?? throw "null pointer dereference").trailer = (@:checkr _t ?? throw "null pointer dereference").trailer;
            } else if (go.Go.typeEquals(__type__, go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsedotresponse.__type__godot_internaldotnetdothttpdotHttp_responsedotResponse }))) {
                var _rr:go.Ref<go._internal.net.http.Http_response.Response> = __type__ == null ? (null : go.Ref<go._internal.net.http.Http_response.Response>) : __type__.__underlying__() == null ? (null : go.Ref<go._internal.net.http.Http_response.Response>) : go.Go.fromAsInterfaceToValue(__type__ == null ? (null : go.Ref<go._internal.net.http.Http_response.Response>) : __type__.__underlying__().value);
                (@:checkr _rr ?? throw "null pointer dereference").body = (@:checkr _t ?? throw "null pointer dereference").body;
                (@:checkr _rr ?? throw "null pointer dereference").contentLength = (@:checkr _t ?? throw "null pointer dereference").contentLength;
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L593"
                if ((@:checkr _t ?? throw "null pointer dereference").chunked) {
                    (@:checkr _rr ?? throw "null pointer dereference").transferEncoding = (new go.Slice<go.GoString>(1, 1, ...[("chunked" : go.GoString)]).__setString__() : go.Slice<go.GoString>);
                };
                (@:checkr _rr ?? throw "null pointer dereference").close = (@:checkr _t ?? throw "null pointer dereference").close;
                (@:checkr _rr ?? throw "null pointer dereference").trailer = (@:checkr _t ?? throw "null pointer dereference").trailer;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transfer.go#L600"
        return _err = (null : go.Error);
    }
