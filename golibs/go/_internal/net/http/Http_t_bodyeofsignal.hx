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
@:structInit @:using(go._internal.net.http.Http_t_bodyeofsignal_static_extension.T_bodyEOFSignal_static_extension) @:using(go._internal.net.http.Http_t_bodyeofsignal_static_extension.T_bodyEOFSignal_static_extension) class T_bodyEOFSignal {
    public var _body : go._internal.io.Io_readcloser.ReadCloser = (null : go._internal.io.Io_readcloser.ReadCloser);
    public var _mu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _closed : Bool = false;
    public var _rerr : go.Error = (null : go.Error);
    public var _fn : go.Error -> go.Error = null;
    public var _earlyCloseFn : () -> go.Error = null;
    public function new(?_body:go._internal.io.Io_readcloser.ReadCloser, ?_mu:go._internal.sync.Sync_mutex.Mutex, ?_closed:Bool, ?_rerr:go.Error, ?_fn:go.Error -> go.Error, ?_earlyCloseFn:() -> go.Error) {
        if (_body != null) this._body = _body;
        if (_mu != null) this._mu = _mu;
        if (_closed != null) this._closed = _closed;
        if (_rerr != null) this._rerr = _rerr;
        if (_fn != null) this._fn = _fn;
        if (_earlyCloseFn != null) this._earlyCloseFn = _earlyCloseFn;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_body", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser }, optional : false }, { name : "_mu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_closed", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_rerr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }, { name : "_fn", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [_internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> [_internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }, { name : "_earlyCloseFn", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [_internal.gotype.Gotype___type__godoterror.__type__godotError] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }])));
    public function __copy__() {
        return new T_bodyEOFSignal(_body, _mu, _closed, _rerr, _fn, _earlyCloseFn);
    }
}
