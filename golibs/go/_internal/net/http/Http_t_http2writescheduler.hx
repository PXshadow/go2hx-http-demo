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
@:interface typedef T_http2WriteScheduler = go.StructType & {
    /**
        * OpenStream opens a new stream in the write scheduler.
        * It is illegal to call this with streamID=0 or with a streamID that is
        * already open -- the call may panic.
        
        
    **/
    @:interfacetypeffun
    public dynamic function openStream(_streamID:go.GoUInt32, _options:go._internal.net.http.Http_t_http2openstreamoptions.T_http2OpenStreamOptions):Void;
    /**
        * CloseStream closes a stream in the write scheduler. Any frames queued on
        * this stream should be discarded. It is illegal to call this on a stream
        * that is not open -- the call may panic.
        
        
    **/
    @:interfacetypeffun
    public dynamic function closeStream(_streamID:go.GoUInt32):Void;
    /**
        * AdjustStream adjusts the priority of the given stream. This may be called
        * on a stream that has not yet been opened or has been closed. Note that
        * RFC 7540 allows PRIORITY frames to be sent on streams in any state. See:
        * https://tools.ietf.org/html/rfc7540#section-5.1
        
        
    **/
    @:interfacetypeffun
    public dynamic function adjustStream(_streamID:go.GoUInt32, _priority:go._internal.net.http.Http_t_http2priorityparam.T_http2PriorityParam):Void;
    /**
        * Push queues a frame in the scheduler. In most cases, this will not be
        * called with wr.StreamID()!=0 unless that stream is currently open. The one
        * exception is RST_STREAM frames, which may be sent on idle or closed streams.
        
        
    **/
    @:interfacetypeffun
    public dynamic function push(_wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest):Void;
    /**
        * Pop dequeues the next frame to write. Returns false if no frames can
        * be written. Frames with a given wr.StreamID() are Pop'd in the same
        * order they are Push'd, except RST_STREAM frames. No frames should be
        * discarded except by CloseStream.
        
        
    **/
    @:interfacetypeffun
    public dynamic function pop():{ var _0 : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest; var _1 : Bool; };
};
