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
@:keep @:allow(go._internal.net.http.Http.T_http2SettingID_asInterface) class T_http2SettingID_static_extension {
    @:keep
    @:tdfield
    static public function string( _s:go._internal.net.http.Http_t_http2settingid.T_http2SettingID):go.GoString {
        @:recv var _s:go._internal.net.http.Http_t_http2settingid.T_http2SettingID = _s;
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3478"
        {
            var __tmp__ = (go._internal.net.http.Http__http2settingname._http2settingName != null && go._internal.net.http.Http__http2settingname._http2settingName.__exists__(_s) ? { _0 : go._internal.net.http.Http__http2settingname._http2settingName[_s], _1 : true } : { _0 : ("" : go.GoString), _1 : false }), _v:go.GoString = __tmp__._0, _ok:Bool = __tmp__._1;
            if (_ok) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3479"
                return _v?.__copy__();
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/h2_bundle.go#L3481"
        return go._internal.fmt.Fmt_sprintf.sprintf(("UNKNOWN_SETTING_%d" : go.GoString), new go.AnyInterface((_s : go.GoUInt16), new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.basic(uint16_kind))))?.__copy__();
    }
}
