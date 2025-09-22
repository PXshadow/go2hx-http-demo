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
@:keep class T_http2writeContext_static_extension {
    @:interfacetypeffun
    static public function headerEncoder(t:go._internal.net.http.Http_t_http2writecontext.T_http2writeContext):{ var _0 : go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_encoder.Encoder>; var _1 : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>; } return t.headerEncoder();
    @:interfacetypeffun
    static public function closeConn(t:go._internal.net.http.Http_t_http2writecontext.T_http2writeContext):go.Error return t.closeConn();
    @:interfacetypeffun
    static public function flush(t:go._internal.net.http.Http_t_http2writecontext.T_http2writeContext):go.Error return t.flush();
    @:interfacetypeffun
    static public function framer(t:go._internal.net.http.Http_t_http2writecontext.T_http2writeContext):go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> return t.framer();
}
