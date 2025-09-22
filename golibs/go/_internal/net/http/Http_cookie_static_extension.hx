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
@:keep @:allow(go._internal.net.http.Http.Cookie_asInterface) class Cookie_static_extension {
    @:keep
    @:tdfield
    static public function valid( _c:go.Ref<go._internal.net.http.Http_cookie.Cookie>):go.Error {
        @:recv var _c:go.Ref<go._internal.net.http.Http_cookie.Cookie> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L244"
        if (({
            final value = _c;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L245"
            return go._internal.errors.Errors_new_.new_(("http: nil Cookie" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L247"
        if (!go._internal.net.http.Http__iscookienamevalid._isCookieNameValid((@:checkr _c ?? throw "null pointer dereference").name?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L248"
            return go._internal.errors.Errors_new_.new_(("http: invalid Cookie.Name" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L250"
        if ((!(@:checkr _c ?? throw "null pointer dereference").expires.isZero() && !go._internal.net.http.Http__validcookieexpires._validCookieExpires((@:checkr _c ?? throw "null pointer dereference").expires?.__copy__()) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L251"
            return go._internal.errors.Errors_new_.new_(("http: invalid Cookie.Expires" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L253"
        {
            var _i = (0 : go.GoInt);
            while ((_i < ((@:checkr _c ?? throw "null pointer dereference").value.length) : Bool)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L254"
                if (!go._internal.net.http.Http__validcookievaluebyte._validCookieValueByte((@:checkr _c ?? throw "null pointer dereference").value[(_i : go.GoInt)])) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L255"
                    return go._internal.fmt.Fmt_errorf.errorf(("http: invalid byte %q in Cookie.Value" : go.GoString), new go.AnyInterface((@:checkr _c ?? throw "null pointer dereference").value[(_i : go.GoInt)], new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint8_kind))));
                };
                _i++;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L258"
        if ((((@:checkr _c ?? throw "null pointer dereference").path.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L259"
            {
                var _i = (0 : go.GoInt);
                while ((_i < ((@:checkr _c ?? throw "null pointer dereference").path.length) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L260"
                    if (!go._internal.net.http.Http__validcookiepathbyte._validCookiePathByte((@:checkr _c ?? throw "null pointer dereference").path[(_i : go.GoInt)])) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L261"
                        return go._internal.fmt.Fmt_errorf.errorf(("http: invalid byte %q in Cookie.Path" : go.GoString), new go.AnyInterface((@:checkr _c ?? throw "null pointer dereference").path[(_i : go.GoInt)], new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint8_kind))));
                    };
                    _i++;
                };
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L265"
        if ((((@:checkr _c ?? throw "null pointer dereference").domain.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L266"
            if (!go._internal.net.http.Http__validcookiedomain._validCookieDomain((@:checkr _c ?? throw "null pointer dereference").domain?.__copy__())) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L267"
                return go._internal.errors.Errors_new_.new_(("http: invalid Cookie.Domain" : go.GoString));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L270"
        return (null : go.Error);
    }
    @:keep
    @:tdfield
    static public function string( _c:go.Ref<go._internal.net.http.Http_cookie.Cookie>):go.GoString {
        @:recv var _c:go.Ref<go._internal.net.http.Http_cookie.Cookie> = _c;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L180"
        if ((({
            final value = _c;
            (value == null || (value : Dynamic).__nil__);
        }) || !go._internal.net.http.Http__iscookienamevalid._isCookieNameValid((@:checkr _c ?? throw "null pointer dereference").name?.__copy__()) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L181"
            return (go.Go.str() : go.GoString)?.__copy__();
        };
        {};
        var _b:go._internal.strings.Strings_builder.Builder = ({} : go._internal.strings.Strings_builder.Builder);
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L187"
        _b.grow(((((((@:checkr _c ?? throw "null pointer dereference").name.length) + ((@:checkr _c ?? throw "null pointer dereference").value.length) : go.GoInt) + ((@:checkr _c ?? throw "null pointer dereference").domain.length) : go.GoInt) + ((@:checkr _c ?? throw "null pointer dereference").path.length) : go.GoInt) + (110 : go.GoInt) : go.GoInt));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L188"
        _b.writeString((@:checkr _c ?? throw "null pointer dereference").name?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L189"
        _b.writeRune((61 : go.GoInt32));
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L190"
        _b.writeString(go._internal.net.http.Http__sanitizecookievalue._sanitizeCookieValue((@:checkr _c ?? throw "null pointer dereference").value?.__copy__())?.__copy__());
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L192"
        if ((((@:checkr _c ?? throw "null pointer dereference").path.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L193"
            _b.writeString(("; Path=" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L194"
            _b.writeString(go._internal.net.http.Http__sanitizecookiepath._sanitizeCookiePath((@:checkr _c ?? throw "null pointer dereference").path?.__copy__())?.__copy__());
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L196"
        if ((((@:checkr _c ?? throw "null pointer dereference").domain.length) > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L197"
            if (go._internal.net.http.Http__validcookiedomain._validCookieDomain((@:checkr _c ?? throw "null pointer dereference").domain?.__copy__())) {
                var _d = ((@:checkr _c ?? throw "null pointer dereference").domain?.__copy__() : go.GoString);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L203"
                if (_d[(0 : go.GoInt)] == ((46 : go.GoUInt8))) {
                    _d = (_d.__slice__((1 : go.GoInt)) : go.GoString)?.__copy__();
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L206"
                _b.writeString(("; Domain=" : go.GoString));
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L207"
                _b.writeString(_d?.__copy__());
            } else {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L209"
                go._internal.log.Log_printf.printf(("net/http: invalid Cookie.Domain %q; dropping domain attribute" : go.GoString), new go.AnyInterface((@:checkr _c ?? throw "null pointer dereference").domain, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(string_kind))));
            };
        };
        var _buf:go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(29, 29).__setNumber32__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L213"
        if (go._internal.net.http.Http__validcookieexpires._validCookieExpires((@:checkr _c ?? throw "null pointer dereference").expires?.__copy__())) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L214"
            _b.writeString(("; Expires=" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L215"
            _b.write((@:checkr _c ?? throw "null pointer dereference").expires.uTC().appendFormat((_buf.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>), ("Mon, 02 Jan 2006 15:04:05 GMT" : go.GoString)));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L217"
        if (((@:checkr _c ?? throw "null pointer dereference").maxAge > (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L218"
            _b.writeString(("; Max-Age=" : go.GoString));
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L219"
            _b.write(go._internal.strconv.Strconv_appendint.appendInt((_buf.__slice__(0, (0 : go.GoInt)) : go.Slice<go.GoUInt8>), ((@:checkr _c ?? throw "null pointer dereference").maxAge : go.GoInt64), (10 : go.GoInt)));
        } else if (((@:checkr _c ?? throw "null pointer dereference").maxAge < (0 : go.GoInt) : Bool)) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L221"
            _b.writeString(("; Max-Age=0" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L223"
        if ((@:checkr _c ?? throw "null pointer dereference").httpOnly) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L224"
            _b.writeString(("; HttpOnly" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L226"
        if ((@:checkr _c ?? throw "null pointer dereference").secure) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L227"
            _b.writeString(("; Secure" : go.GoString));
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L229"
        {
            final __value__ = (@:checkr _c ?? throw "null pointer dereference").sameSite;
            if (__value__ == ((1 : go._internal.net.http.Http_samesite.SameSite))) {} else if (__value__ == ((4 : go._internal.net.http.Http_samesite.SameSite))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L233"
                _b.writeString(("; SameSite=None" : go.GoString));
            } else if (__value__ == ((2 : go._internal.net.http.Http_samesite.SameSite))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L235"
                _b.writeString(("; SameSite=Lax" : go.GoString));
            } else if (__value__ == ((3 : go._internal.net.http.Http_samesite.SameSite))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L237"
                _b.writeString(("; SameSite=Strict" : go.GoString));
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/cookie.go#L239"
        return (_b.string() : go.GoString)?.__copy__();
    }
}
