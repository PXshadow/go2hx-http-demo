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
@:structInit @:using(go._internal.net.http.Http_t_http2framewriterequest_static_extension.T_http2FrameWriteRequest_static_extension) @:using(go._internal.net.http.Http_t_http2framewriterequest_static_extension.T_http2FrameWriteRequest_static_extension) class T_http2FrameWriteRequest {
    public var _write : go._internal.net.http.Http_t_http2writeframer.T_http2writeFramer = (null : go._internal.net.http.Http_t_http2writeframer.T_http2writeFramer);
    public var _stream : go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream> = (null : go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>);
    public var _done : go.Chan<go.Error> = (null : go.Chan<go.Error>);
    public function new(?_write:go._internal.net.http.Http_t_http2writeframer.T_http2writeFramer, ?_stream:go.Ref<go._internal.net.http.Http_t_http2stream.T_http2stream>, ?_done:go.Chan<go.Error>) {
        if (_write != null) this._write = _write;
        if (_stream != null) this._stream = _stream;
        if (_done != null) this._done = _done;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_write", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2writeframerdott_http2writeframer.__type__godot_internaldotnetdothttpdotHttp_t_http2writeframerdotT_http2writeFramer }, optional : false }, { name : "_stream", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2streamdott_http2stream.__type__godot_internaldotnetdothttpdotHttp_t_http2streamdotT_http2stream }) }, optional : false }, { name : "_done", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }) }, optional : false }])));
    public function __copy__() {
        return new T_http2FrameWriteRequest(_write, _stream, _done);
    }
}
