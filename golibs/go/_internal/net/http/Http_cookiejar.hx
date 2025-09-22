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
@:interface typedef CookieJar = go.StructType & {
    /**
        * SetCookies handles the receipt of the cookies in a reply for the
        * given URL.  It may or may not choose to save the cookies, depending
        * on the jar's policy and implementation.
        
        
    **/
    @:interfacetypeffun
    public dynamic function setCookies(_u:go.Ref<go._internal.net.url.Url_url.URL>, _cookies:go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>>):Void;
    /**
        * Cookies returns the cookies to send in a request for the given URL.
        * It is up to the implementation to honor the standard cookie use
        * restrictions such as in RFC 6265.
        
        
    **/
    @:interfacetypeffun
    public dynamic function cookies(_u:go.Ref<go._internal.net.url.Url_url.URL>):go.Slice<go.Ref<go._internal.net.http.Http_cookie.Cookie>>;
};
