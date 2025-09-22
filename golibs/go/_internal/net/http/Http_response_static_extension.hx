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
@:keep @:allow(go._internal.net.http.Http.Response_asInterface) class Response_static_extension {
    @:keep
    @:tdfield
    static public function _isProtocolSwitch( _r:go.Ref<go._internal.net.http.Http_response.Response>):Bool {
        @:recv var _r:go.Ref<go._internal.net.http.Http_response.Response> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L357"
        return go._internal.net.http.Http__isprotocolswitchresponse._isProtocolSwitchResponse((@:checkr _r ?? throw "null pointer dereference").statusCode, (@:checkr _r ?? throw "null pointer dereference").header);
    }
    @:keep
    @:tdfield
    static public function _bodyIsWritable( _r:go.Ref<go._internal.net.http.Http_response.Response>):Bool {
        @:recv var _r:go.Ref<go._internal.net.http.Http_response.Response> = _r;
        var __tmp__ = @:castTranslate try {
            { _0 : (go.Go.typeAssert(({
                final __t__ = (@:checkr _r ?? throw "null pointer dereference").body;
                if (__t__ == null) {
                    new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser)).__setNil__();
                } else {
                    new go.AnyInterface(__t__, __t__.__underlying__().type);
                };
            }), _internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter) : go._internal.io.Io_writer.Writer), _1 : true };
        } catch(__exception__) {
            { _0 : (null : go._internal.io.Io_writer.Writer), _1 : false };
        }, __12 = __tmp__._0, _ok = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L351"
        return _ok;
    }
    @:keep
    @:tdfield
    static public function _closeBody( _r:go.Ref<go._internal.net.http.Http_response.Response>):Void {
        @:recv var _r:go.Ref<go._internal.net.http.Http_response.Response> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L337"
        if ((@:checkr _r ?? throw "null pointer dereference").body != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L338"
            (@:checkr _r ?? throw "null pointer dereference").body.close();
        };
    }
    @:keep
    @:tdfield
    static public function write( _r:go.Ref<go._internal.net.http.Http_response.Response>, _w:go._internal.io.Io_writer.Writer):go.Error {
        @:recv var _r:go.Ref<go._internal.net.http.Http_response.Response> = _r;
        var _text = ((@:checkr _r ?? throw "null pointer dereference").status?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L248"
        if (_text == ((go.Go.str() : go.GoString))) {
            _text = go._internal.net.http.Http_statustext.statusText((@:checkr _r ?? throw "null pointer dereference").statusCode)?.__copy__();
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L250"
            if (_text == ((go.Go.str() : go.GoString))) {
                _text = (("status code " : go.GoString) + go._internal.strconv.Strconv_itoa.itoa((@:checkr _r ?? throw "null pointer dereference").statusCode)?.__copy__() : go.GoString)?.__copy__();
            };
        } else {
            _text = go._internal.strings.Strings_trimprefix.trimPrefix(_text?.__copy__(), (go._internal.strconv.Strconv_itoa.itoa((@:checkr _r ?? throw "null pointer dereference").statusCode) + (" " : go.GoString)?.__copy__() : go.GoString)?.__copy__())?.__copy__();
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L259"
        {
            var __tmp__ = go._internal.fmt.Fmt_fprintf.fprintf(_w, ("HTTP/%d.%d %03d %s\r\n" : go.GoString), new go.AnyInterface((@:checkr _r ?? throw "null pointer dereference").protoMajor, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), new go.AnyInterface((@:checkr _r ?? throw "null pointer dereference").protoMinor, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), new go.AnyInterface((@:checkr _r ?? throw "null pointer dereference").statusCode, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(int_kind))), new go.AnyInterface(_text, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind)))), __12:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L260"
                return _err;
            };
        };
        var _r1 = (go.Go.setRef(({} : go._internal.net.http.Http_response.Response), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsedotresponse.__type__godot_internaldotnetdothttpdotHttp_responsedotResponse })) : go.Ref<go._internal.net.http.Http_response.Response>);
        {
            var __tmp__ = (_r : go._internal.net.http.Http_response.Response)?.__copy__();
            var x = (_r1 : go._internal.net.http.Http_response.Response);
            x.status = __tmp__?.status;
            x.statusCode = __tmp__?.statusCode;
            x.proto = __tmp__?.proto;
            x.protoMajor = __tmp__?.protoMajor;
            x.protoMinor = __tmp__?.protoMinor;
            x.header = __tmp__?.header;
            x.body = __tmp__?.body;
            x.contentLength = __tmp__?.contentLength;
            x.transferEncoding = __tmp__?.transferEncoding;
            x.close = __tmp__?.close;
            x.uncompressed = __tmp__?.uncompressed;
            x.trailer = __tmp__?.trailer;
            x.request = __tmp__?.request;
            x.tLS = __tmp__?.tLS;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L266"
        if ((((@:checkr _r1 ?? throw "null pointer dereference").contentLength == (0i64 : go.GoInt64)) && ((@:checkr _r1 ?? throw "null pointer dereference").body != null) : Bool)) {
            var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(1, 1).__setNumber32__();
            var __tmp__ = (@:checkr _r1 ?? throw "null pointer dereference").body.read((_buf.__slice__(0) : go.Slice<go.GoUInt8>)), _n:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L270"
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
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L271"
                return _err;
            };
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L273"
            if (_n == ((0 : go.GoInt))) {
                (@:checkr _r1 ?? throw "null pointer dereference").body = go.Go.asInterface(go._internal.net.http.Http_nobody.noBody, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_nobodydott_nobody.__type__godot_internaldotnetdothttpdotHttp_t_nobodydotT_noBody);
            } else {
                (@:checkr _r1 ?? throw "null pointer dereference").contentLength = (-1i64 : go.GoInt64);
                (@:checkr _r1 ?? throw "null pointer dereference").body = go.Go.asInterface(({ reader : go._internal.io.Io_multireader.multiReader(go.Go.asInterface(go._internal.bytes.Bytes_newreader.newReader((_buf.__slice__(0, (1 : go.GoInt)) : go.Slice<go.GoUInt8>)), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_readerdotreader.__type__godot_internaldotbytesdotBytes_readerdotReader })), (@:checkr _r ?? throw "null pointer dereference").body), closer : (@:checkr _r ?? throw "null pointer dereference").body } : go._internal.net.http.Http_t__struct_1.T__struct_1), go._internal.internal.reflect.GoType.structType([{ name : "reader", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader }, optional : false }, { name : "closer", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_closerdotcloser.__type__godot_internaldotiodotIo_closerdotCloser }, optional : false }]));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L292"
        if ((((((@:checkr _r1 ?? throw "null pointer dereference").contentLength == ((-1i64 : go.GoInt64)) && !(@:checkr _r1 ?? throw "null pointer dereference").close : Bool) && _r1.protoAtLeast((1 : go.GoInt), (1 : go.GoInt)) : Bool) && !go._internal.net.http.Http__chunked._chunked((@:checkr _r1 ?? throw "null pointer dereference").transferEncoding) : Bool) && !(@:checkr _r1 ?? throw "null pointer dereference").uncompressed : Bool)) {
            (@:checkr _r1 ?? throw "null pointer dereference").close = true;
        };
        var __tmp__ = go._internal.net.http.Http__newtransferwriter._newTransferWriter(new go.AnyInterface(go.Go.asInterface(_r1, _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsedotresponse.__type__godot_internaldotnetdothttpdotHttp_responsedotResponse), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsedotresponse.__type__godot_internaldotnetdothttpdotHttp_responsedotResponse })))), _tw:go.Ref<go._internal.net.http.Http_t_transferwriter.T_transferWriter> = __tmp__._0, _err:go.Error = __tmp__._1;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L298"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L299"
            return _err;
        };
        _err = _tw._writeHeader(_w, null);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L302"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L303"
            return _err;
        };
        _err = (@:checkr _r ?? throw "null pointer dereference").header.writeSubset(_w, go._internal.net.http.Http__respexcludeheader._respExcludeHeader);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L308"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L309"
            return _err;
        };
        var _contentLengthAlreadySent = (_tw._shouldSendContentLength() : Bool);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L315"
        if (((((@:checkr _r1 ?? throw "null pointer dereference").contentLength == ((0i64 : go.GoInt64)) && !go._internal.net.http.Http__chunked._chunked((@:checkr _r1 ?? throw "null pointer dereference").transferEncoding) : Bool) && !_contentLengthAlreadySent : Bool) && go._internal.net.http.Http__bodyallowedforstatus._bodyAllowedForStatus((@:checkr _r ?? throw "null pointer dereference").statusCode) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L316"
            {
                var __tmp__ = go._internal.io.Io_writestring.writeString(_w, ("Content-Length: 0\r\n" : go.GoString)), __13:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                if (_err != null) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L317"
                    return _err;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L322"
        {
            var __tmp__ = go._internal.io.Io_writestring.writeString(_w, ("\r\n" : go.GoString)), __13:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
            if (_err != null) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L323"
                return _err;
            };
        };
        _err = _tw._writeBody(_w);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L328"
        if (_err != null) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L329"
            return _err;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L333"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function protoAtLeast( _r:go.Ref<go._internal.net.http.Http_response.Response>, _major:go.GoInt, _minor:go.GoInt):Bool {
        @:recv var _r:go.Ref<go._internal.net.http.Http_response.Response> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L225"
        return (((@:checkr _r ?? throw "null pointer dereference").protoMajor > _major : Bool) || ((@:checkr _r ?? throw "null pointer dereference").protoMajor == (_major) && ((@:checkr _r ?? throw "null pointer dereference").protoMinor >= _minor : Bool) : Bool) : Bool);
    }
    @:keep
    @:tdfield
    static public function location( _r:go.Ref<go._internal.net.http.Http_response.Response>):{ var _0 : go.Ref<go._internal.net.url.Url_url.URL>; var _1 : go.Error; } {
        @:recv var _r:go.Ref<go._internal.net.http.Http_response.Response> = _r;
        var _lv = ((@:checkr _r ?? throw "null pointer dereference").header.get(("Location" : go.GoString))?.__copy__() : go.GoString);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L139"
        if (_lv == ((go.Go.str() : go.GoString))) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L140"
            return { _0 : null, _1 : go._internal.net.http.Http_errnolocation.errNoLocation };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L142"
        if ((({
            final value = (@:checkr _r ?? throw "null pointer dereference").request;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) && ({
            final value = (@:checkr (@:checkr _r ?? throw "null pointer dereference").request ?? throw "null pointer dereference").uRL;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        }) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L143"
            return (@:checkr (@:checkr _r ?? throw "null pointer dereference").request ?? throw "null pointer dereference").uRL.parse(_lv?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L145"
        return go._internal.net.url.Url_parse.parse(_lv?.__copy__());
    }
    @:keep
    @:tdfield
    static public function cookies( _r:go.Ref<go._internal.net.http.Http_response.Response>):go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>> {
        @:recv var _r:go.Ref<go._internal.net.http.Http_response.Response> = _r;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/response.go#L126"
        return go._internal.net.http.Http__readsetcookies._readSetCookies((@:checkr _r ?? throw "null pointer dereference").header);
    }
}
