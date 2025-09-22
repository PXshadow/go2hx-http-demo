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
@:interface typedef T_http2writeContext = go.StructType & {
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function framer():go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>;
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function flush():go.Error;
    /**
        
        
        
    **/
    @:interfacetypeffun
    public dynamic function closeConn():go.Error;
    /**
        * HeaderEncoder returns an HPACK encoder that writes to the
        * returned buffer.
        
        
    **/
    @:interfacetypeffun
    public dynamic function headerEncoder():{ var _0 : go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_encoder.Encoder>; var _1 : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>; };
};
