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
@:keep @:allow(go._internal.net.http.Http.T_socksUsernamePassword_asInterface) class T_socksUsernamePassword_static_extension {
    @:keep
    @:tdfield
    static public function authenticate( _up:go.Ref<go._internal.net.http.Http_t_socksusernamepassword.T_socksUsernamePassword>, _ctx:go._internal.context.Context_context.Context, _rw:go._internal.io.Io_readwriter.ReadWriter, _auth:go._internal.net.http.Http_t_socksauthmethod.T_socksAuthMethod):go.Error {
        @:recv var _up:go.Ref<go._internal.net.http.Http_t_socksusernamepassword.T_socksUsernamePassword> = _up;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L444"
        {
            final __value__ = _auth;
            if (__value__ == ((0 : go._internal.net.http.Http_t_socksauthmethod.T_socksAuthMethod))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L446"
                return (null : go.Error);
            } else if (__value__ == ((2 : go._internal.net.http.Http_t_socksauthmethod.T_socksAuthMethod))) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L448"
                if (((((@:checkr _up ?? throw "null pointer dereference").username.length) == ((0 : go.GoInt)) || (((@:checkr _up ?? throw "null pointer dereference").username.length) > (255 : go.GoInt) : Bool) : Bool) || (((@:checkr _up ?? throw "null pointer dereference").password.length) > (255 : go.GoInt) : Bool) : Bool)) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L449"
                    return go._internal.errors.Errors_new_.new_(("invalid username/password" : go.GoString));
                };
                var _b = (new go.Slice<go.GoUInt8>(1, 1, ...[(1 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>);
                _b = (_b.__append__(((@:checkr _up ?? throw "null pointer dereference").username.length : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                _b = (_b.__append__(...((@:checkr _up ?? throw "null pointer dereference").username : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                _b = (_b.__append__(((@:checkr _up ?? throw "null pointer dereference").password.length : go.GoUInt8)) : go.Slice<go.GoUInt8>);
                _b = (_b.__append__(...((@:checkr _up ?? throw "null pointer dereference").password : Array<go.GoUInt8>)) : go.Slice<go.GoUInt8>);
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L458"
                {
                    var __tmp__ = _rw.write(_b), __12:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L459"
                        return _err;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L461"
                {
                    var __tmp__ = go._internal.io.Io_readfull.readFull(_rw, (_b.__slice__(0, (2 : go.GoInt)) : go.Slice<go.GoUInt8>)), __13:go.GoInt = __tmp__._0, _err:go.Error = __tmp__._1;
                    if (_err != null) {
                        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L462"
                        return _err;
                    };
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L464"
                if (_b[(0 : go.GoInt)] != ((1 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L465"
                    return go._internal.errors.Errors_new_.new_(("invalid username/password version" : go.GoString));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L467"
                if (_b[(1 : go.GoInt)] != ((0 : go.GoUInt8))) {
                    //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L468"
                    return go._internal.errors.Errors_new_.new_(("username/password authentication failed" : go.GoString));
                };
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L470"
                return (null : go.Error);
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/socks_bundle.go#L472"
        return go._internal.errors.Errors_new_.new_((("unsupported authentication method " : go.GoString) + go._internal.strconv.Strconv_itoa.itoa((_auth : go.GoInt))?.__copy__() : go.GoString)?.__copy__());
    }
}
