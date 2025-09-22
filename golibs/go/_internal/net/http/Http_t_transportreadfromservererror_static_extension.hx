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
@:keep @:allow(go._internal.net.http.Http.T_transportReadFromServerError_asInterface) class T_transportReadFromServerError_static_extension {
    @:keep
    @:tdfield
    static public function error( _e:go._internal.net.http.Http_t_transportreadfromservererror.T_transportReadFromServerError):go.GoString {
        @:recv var _e:go._internal.net.http.Http_t_transportreadfromservererror.T_transportReadFromServerError = _e?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L904"
        return go._internal.fmt.Fmt_sprintf.sprintf(("net/http: Transport failed to read from server: %v" : go.GoString), ({
            final __t__ = _e._err;
            if (__t__ == null) {
                new go.AnyInterface(null, new go._internal.internal.reflect.Reflect._Type(_internal.gotype.Gotype___type__godoterror.__type__godotError)).__setNil__();
            } else {
                new go.AnyInterface(__t__, __t__.__underlying__().type);
            };
        }))?.__copy__();
    }
    @:keep
    @:tdfield
    static public function unwrap( _e:go._internal.net.http.Http_t_transportreadfromservererror.T_transportReadFromServerError):go.Error {
        @:recv var _e:go._internal.net.http.Http_t_transportreadfromservererror.T_transportReadFromServerError = _e?.__copy__();
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/transport.go#L901"
        return _e._err;
    }
}
