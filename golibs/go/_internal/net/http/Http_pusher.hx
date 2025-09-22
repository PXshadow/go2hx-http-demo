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
@:interface typedef Pusher = go.StructType & {
    /**
        * Push initiates an HTTP/2 server push. This constructs a synthetic
        * request using the given target and options, serializes that request
        * into a PUSH_PROMISE frame, then dispatches that request using the
        * server's request handler. If opts is nil, default options are used.
        * 
        * The target must either be an absolute path (like "/path") or an absolute
        * URL that contains a valid host and the same scheme as the parent request.
        * If the target is a path, it will inherit the scheme and host of the
        * parent request.
        * 
        * The HTTP/2 spec disallows recursive pushes and cross-authority pushes.
        * Push may or may not detect these invalid pushes; however, invalid
        * pushes will be detected and canceled by conforming clients.
        * 
        * Handlers that wish to push URL X should call Push before sending any
        * data that may trigger a request for URL X. This avoids a race where the
        * client issues requests for X before receiving the PUSH_PROMISE for X.
        * 
        * Push will run in a separate goroutine making the order of arrival
        * non-deterministic. Any required synchronization needs to be implemented
        * by the caller.
        * 
        * Push returns ErrNotSupported if the client has disabled push or if push
        * is not supported on the underlying connection.
        
        
    **/
    @:interfacetypeffun
    public dynamic function push(_target:go.GoString, _opts:go.Ref<go._internal.net.http.Http_pushoptions.PushOptions>):go.Error;
};
