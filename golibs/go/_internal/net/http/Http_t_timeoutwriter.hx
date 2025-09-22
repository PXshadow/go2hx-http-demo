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
@:structInit @:using(go._internal.net.http.Http_t_timeoutwriter_static_extension.T_timeoutWriter_static_extension) @:using(go._internal.net.http.Http_t_timeoutwriter_static_extension.T_timeoutWriter_static_extension) class T_timeoutWriter {
    public var _w : go._internal.net.http.Http_responsewriter.ResponseWriter = (null : go._internal.net.http.Http_responsewriter.ResponseWriter);
    public var _h : go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
    public var _wbuf : go._internal.bytes.Bytes_buffer.Buffer = ({} : go._internal.bytes.Bytes_buffer.Buffer);
    public var _req : go.Ref<go._internal.net.http.Http_request.Request> = (null : go.Ref<go._internal.net.http.Http_request.Request>);
    public var _mu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _err : go.Error = (null : go.Error);
    public var _wroteHeader : Bool = false;
    public var _code : go.GoInt = 0;
    public function new(?_w:go._internal.net.http.Http_responsewriter.ResponseWriter, ?_h:go._internal.net.http.Http_header.Header, ?_wbuf:go._internal.bytes.Bytes_buffer.Buffer, ?_req:go.Ref<go._internal.net.http.Http_request.Request>, ?_mu:go._internal.sync.Sync_mutex.Mutex, ?_err:go.Error, ?_wroteHeader:Bool, ?_code:go.GoInt) {
        if (_w != null) this._w = _w;
        if (_h != null) this._h = _h;
        if (_wbuf != null) this._wbuf = _wbuf;
        if (_req != null) this._req = _req;
        if (_mu != null) this._mu = _mu;
        if (_err != null) this._err = _err;
        if (_wroteHeader != null) this._wroteHeader = _wroteHeader;
        if (_code != null) this._code = _code;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_w", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_responsewriterdotresponsewriter.__type__godot_internaldotnetdothttpdotHttp_responsewriterdotResponseWriter }, optional : false }, { name : "_h", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader }, optional : false }, { name : "_wbuf", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer }, optional : false }, { name : "_req", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_requestdotrequest.__type__godot_internaldotnetdothttpdotHttp_requestdotRequest }) }, optional : false }, { name : "_mu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }, { name : "_wroteHeader", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_code", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new T_timeoutWriter(_w, _h, _wbuf, _req, _mu, _err, _wroteHeader, _code);
    }
}
