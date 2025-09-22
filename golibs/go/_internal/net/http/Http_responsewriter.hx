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
@:interface typedef ResponseWriter = go.StructType & {
    /**
        * Header returns the header map that will be sent by
        * WriteHeader. The Header map also is the mechanism with which
        * Handlers can set HTTP trailers.
        * 
        * Changing the header map after a call to WriteHeader (or
        * Write) has no effect unless the HTTP status code was of the
        * 1xx class or the modified headers are trailers.
        * 
        * There are two ways to set Trailers. The preferred way is to
        * predeclare in the headers which trailers you will later
        * send by setting the "Trailer" header to the names of the
        * trailer keys which will come later. In this case, those
        * keys of the Header map are treated as if they were
        * trailers. See the example. The second way, for trailer
        * keys not known to the Handler until after the first Write,
        * is to prefix the Header map keys with the TrailerPrefix
        * constant value. See TrailerPrefix.
        * 
        * To suppress automatic response headers (such as "Date"), set
        * their value to nil.
        
        
    **/
    @:interfacetypeffun
    public dynamic function header():go._internal.net.http.Http_header.Header;
    /**
        * Write writes the data to the connection as part of an HTTP reply.
        * 
        * If WriteHeader has not yet been called, Write calls
        * WriteHeader(http.StatusOK) before writing the data. If the Header
        * does not contain a Content-Type line, Write adds a Content-Type set
        * to the result of passing the initial 512 bytes of written data to
        * DetectContentType. Additionally, if the total size of all written
        * data is under a few KB and there are no Flush calls, the
        * Content-Length header is added automatically.
        * 
        * Depending on the HTTP protocol version and the client, calling
        * Write or WriteHeader may prevent future reads on the
        * Request.Body. For HTTP/1.x requests, handlers should read any
        * needed request body data before writing the response. Once the
        * headers have been flushed (due to either an explicit Flusher.Flush
        * call or writing enough data to trigger a flush), the request body
        * may be unavailable. For HTTP/2 requests, the Go HTTP server permits
        * handlers to continue to read the request body while concurrently
        * writing the response. However, such behavior may not be supported
        * by all HTTP/2 clients. Handlers should read before writing if
        * possible to maximize compatibility.
        
        
    **/
    @:interfacetypeffun
    public dynamic function write(_0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; };
    /**
        * WriteHeader sends an HTTP response header with the provided
        * status code.
        * 
        * If WriteHeader is not called explicitly, the first call to Write
        * will trigger an implicit WriteHeader(http.StatusOK).
        * Thus explicit calls to WriteHeader are mainly used to
        * send error codes or 1xx informational responses.
        * 
        * The provided code must be a valid HTTP 1xx-5xx status code.
        * Any number of 1xx headers may be written, followed by at most
        * one 2xx-5xx header. 1xx headers are sent immediately, but 2xx-5xx
        * headers may be buffered. Use the Flusher interface to send
        * buffered data. The header map is cleared when 2xx-5xx headers are
        * sent, but not with 1xx headers.
        * 
        * The server will automatically send a 100 (Continue) header
        * on the first read from the request body if the request has
        * an "Expect: 100-continue" header.
        
        
    **/
    @:interfacetypeffun
    public dynamic function writeHeader(_statusCode:go.GoInt):Void;
};
