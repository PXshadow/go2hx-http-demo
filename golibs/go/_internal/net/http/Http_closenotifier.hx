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
@:interface typedef CloseNotifier = go.StructType & {
    /**
        * CloseNotify returns a channel that receives at most a
        * single value (true) when the client connection has gone
        * away.
        * 
        * CloseNotify may wait to notify until Request.Body has been
        * fully read.
        * 
        * After the Handler has returned, there is no guarantee
        * that the channel receives a value.
        * 
        * If the protocol is HTTP/1.1 and CloseNotify is called while
        * processing an idempotent request (such a GET) while
        * HTTP/1.1 pipelining is in use, the arrival of a subsequent
        * pipelined request may cause a value to be sent on the
        * returned channel. In practice HTTP/1.1 pipelining is not
        * enabled in browsers and not seen often in the wild. If this
        * is a problem, use HTTP/2 or only use CloseNotify on methods
        * such as POST.
        
        
    **/
    @:interfacetypeffun
    public dynamic function closeNotify():go.Chan<Bool>;
};
