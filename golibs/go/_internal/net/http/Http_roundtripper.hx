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
@:interface typedef RoundTripper = go.StructType & {
    /**
        * RoundTrip executes a single HTTP transaction, returning
        * a Response for the provided Request.
        * 
        * RoundTrip should not attempt to interpret the response. In
        * particular, RoundTrip must return err == nil if it obtained
        * a response, regardless of the response's HTTP status code.
        * A non-nil err should be reserved for failure to obtain a
        * response. Similarly, RoundTrip should not attempt to
        * handle higher-level protocol details such as redirects,
        * authentication, or cookies.
        * 
        * RoundTrip should not modify the request, except for
        * consuming and closing the Request's Body. RoundTrip may
        * read fields of the request in a separate goroutine. Callers
        * should not mutate or reuse the request until the Response's
        * Body has been closed.
        * 
        * RoundTrip must always close the body, including on errors,
        * but depending on the implementation may do so in a separate
        * goroutine even after RoundTrip returns. This means that
        * callers wanting to reuse the body for subsequent requests
        * must arrange to wait for the Close call before doing so.
        * 
        * The Request's URL and Header fields must be initialized.
        
        
    **/
    @:interfacetypeffun
    public dynamic function roundTrip(_0:go.Ref<go._internal.net.http.Http_request.Request>):{ var _0 : go.Ref<go._internal.net.http.Http_response.Response>; var _1 : go.Error; };
};
