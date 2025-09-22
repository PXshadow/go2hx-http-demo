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
function _cloneURL(_u:go.Ref<go._internal.net.url.Url_url.URL>):go.Ref<go._internal.net.url.Url_url.URL> {
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/clone.go#L23"
        if (({
            final value = _u;
            (value == null || (value : Dynamic).__nil__);
        })) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/clone.go#L24"
            return null;
        };
        var _u2 = (go.Go.setRef(({} : go._internal.net.url.Url_url.URL), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_urldoturl.__type__godot_internaldotnetdoturldotUrl_urldotURL })) : go.Ref<go._internal.net.url.Url_url.URL>);
        {
            var __tmp__ = (_u : go._internal.net.url.Url_url.URL)?.__copy__();
            var x = (_u2 : go._internal.net.url.Url_url.URL);
            x.scheme = __tmp__?.scheme;
            x.opaque = __tmp__?.opaque;
            x.user = __tmp__?.user;
            x.host = __tmp__?.host;
            x.path = __tmp__?.path;
            x.rawPath = __tmp__?.rawPath;
            x.omitHost = __tmp__?.omitHost;
            x.forceQuery = __tmp__?.forceQuery;
            x.rawQuery = __tmp__?.rawQuery;
            x.fragment = __tmp__?.fragment;
            x.rawFragment = __tmp__?.rawFragment;
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/clone.go#L28"
        if (({
            final value = (@:checkr _u ?? throw "null pointer dereference").user;
            (value != null && ((value : Dynamic).__nil__ == null || !(value : Dynamic).__nil__));
        })) {
            (@:checkr _u2 ?? throw "null pointer dereference").user = (go.Go.setRef(({} : go._internal.net.url.Url_userinfo.Userinfo), go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdoturldoturl_userinfodotuserinfo.__type__godot_internaldotnetdoturldotUrl_userinfodotUserinfo })) : go.Ref<go._internal.net.url.Url_userinfo.Userinfo>);
            {
                var __tmp__ = ((@:checkr _u ?? throw "null pointer dereference").user : go._internal.net.url.Url_userinfo.Userinfo)?.__copy__();
                var x = ((@:checkr _u2 ?? throw "null pointer dereference").user : go._internal.net.url.Url_userinfo.Userinfo);
                x._username = __tmp__?._username;
                x._password = __tmp__?._password;
                x._passwordSet = __tmp__?._passwordSet;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/net/http/clone.go#L32"
        return _u2;
    }
