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
function readResponse(_r:go.Ref<go._internal.bufio.Bufio_reader.Reader>, _req:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; } {
        var _tp = go._internal.net.textproto.Textproto_newreader.newReader(_r);
        var _resp = (go.Go.setRef(({ request : _req } : go._internal.net.http.Http_response.Response), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsedotresponse.__type__godot_internaldotnetdothttpdotHttp_responsedotResponse })) : go.Ref<go._internal.net.http.Http_response.Response>);
        var __tmp__ = _tp.readLine(), _line:go.GoString = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L162"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L163"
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
                _err = go._internal.io.Io_errunexpectedeof.errUnexpectedEOF;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L166"
            return { _0 : null, _1 : _err };
        };
        var __tmp__ = go._internal.strings.Strings_cut.cut(_line?.__copy__(), (" " : go.GoString)), _proto:go.GoString = __tmp__._0, _status:go.GoString = __tmp__._1, _ok:Bool = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L169"
        if (!_ok) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L170"
            return { _0 : null, _1 : go._internal.net.http.Http__badstringerror._badStringError(("malformed HTTP response" : go.GoString), _line?.__copy__()) };
        };
        (@:checkr _resp ?? throw "null pointer dereference").proto = _proto?.__copy__();
        (@:checkr _resp ?? throw "null pointer dereference").status = go._internal.strings.Strings_trimleft.trimLeft(_status?.__copy__(), (" " : go.GoString))?.__copy__();
        var __tmp__ = go._internal.strings.Strings_cut.cut((@:checkr _resp ?? throw "null pointer dereference").status?.__copy__(), (" " : go.GoString)), _statusCode:go.GoString = __tmp__._0, __12:go.GoString = __tmp__._1, __13:Bool = __tmp__._2;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L176"
        if ((_statusCode.length) != ((3 : go.GoInt))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L177"
            return { _0 : null, _1 : go._internal.net.http.Http__badstringerror._badStringError(("malformed HTTP status code" : go.GoString), _statusCode?.__copy__()) };
        };
        {
            var __tmp__ = go._internal.strconv.Strconv_atoi.atoi(_statusCode?.__copy__());
            (@:checkr _resp ?? throw "null pointer dereference").statusCode = @:tmpset0 __tmp__._0;
            _err = @:tmpset0 __tmp__._1;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L180"
        if (((_err != null) || ((@:checkr _resp ?? throw "null pointer dereference").statusCode < (0 : go.GoInt) : Bool) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L181"
            return { _0 : null, _1 : go._internal.net.http.Http__badstringerror._badStringError(("malformed HTTP status code" : go.GoString), _statusCode?.__copy__()) };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L183"
        {
            {
                var __tmp__ = go._internal.net.http.Http_parsehttpversion.parseHTTPVersion((@:checkr _resp ?? throw "null pointer dereference").proto?.__copy__());
                (@:checkr _resp ?? throw "null pointer dereference").protoMajor = @:tmpset0 __tmp__._0;
                (@:checkr _resp ?? throw "null pointer dereference").protoMinor = @:tmpset0 __tmp__._1;
                _ok = @:tmpset0 __tmp__._2;
            };
            if (!_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L184"
                return { _0 : null, _1 : go._internal.net.http.Http__badstringerror._badStringError(("malformed HTTP version" : go.GoString), (@:checkr _resp ?? throw "null pointer dereference").proto?.__copy__()) };
            };
        };
        var __tmp__ = _tp.readMIMEHeader(), _mimeHeader:go._internal.net.textproto.Textproto_mimeheader.MIMEHeader = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L189"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L190"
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
                _err = go._internal.io.Io_errunexpectedeof.errUnexpectedEOF;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L193"
            return { _0 : null, _1 : _err };
        };
        (@:checkr _resp ?? throw "null pointer dereference").header = (_mimeHeader : go._internal.net.http.Http_header.Header);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L197"
        go._internal.net.http.Http__fixpragmacachecontrol._fixPragmaCacheControl((@:checkr _resp ?? throw "null pointer dereference").header);
        _err = go._internal.net.http.Http__readtransfer._readTransfer(new go.AnyInterface(go.Go.asInterface(_resp, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsedotresponse.__type__godot_internaldotnetdothttpdotHttp_responsedotResponse), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsedotresponse.__type__godot_internaldotnetdothttpdotHttp_responsedotResponse }))), _r);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L200"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L201"
            return { _0 : null, _1 : _err };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L204"
        return { _0 : _resp, _1 : (null : go.Error) };
    }
