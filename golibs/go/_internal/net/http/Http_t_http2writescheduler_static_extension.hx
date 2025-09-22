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
@:keep class T_http2WriteScheduler_static_extension {
    @:interfacetypeffun
    static public function pop(t:go._internal.net.http.Http_t_http2writescheduler.T_http2WriteScheduler):{ var _0 : go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest; var _1 : Bool; } return t.pop();
    @:interfacetypeffun
    static public function push(t:go._internal.net.http.Http_t_http2writescheduler.T_http2WriteScheduler, _wr:go._internal.net.http.Http_t_http2framewriterequest.T_http2FrameWriteRequest):Void t.push(_wr);
    @:interfacetypeffun
    static public function adjustStream(t:go._internal.net.http.Http_t_http2writescheduler.T_http2WriteScheduler, _streamID:go.GoUInt32, _priority:go._internal.net.http.Http_t_http2priorityparam.T_http2PriorityParam):Void t.adjustStream(_streamID, _priority);
    @:interfacetypeffun
    static public function closeStream(t:go._internal.net.http.Http_t_http2writescheduler.T_http2WriteScheduler, _streamID:go.GoUInt32):Void t.closeStream(_streamID);
    @:interfacetypeffun
    static public function openStream(t:go._internal.net.http.Http_t_http2writescheduler.T_http2WriteScheduler, _streamID:go.GoUInt32, _options:go._internal.net.http.Http_t_http2openstreamoptions.T_http2OpenStreamOptions):Void t.openStream(_streamID, _options);
}
