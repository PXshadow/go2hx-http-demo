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
@:structInit @:using(go._internal.net.http.Http_t_http2pipe_static_extension.T_http2pipe_static_extension) @:using(go._internal.net.http.Http_t_http2pipe_static_extension.T_http2pipe_static_extension) class T_http2pipe {
    public var _mu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _c : go._internal.sync.Sync_cond.Cond = ({} : go._internal.sync.Sync_cond.Cond);
    public var _b : go._internal.net.http.Http_t_http2pipebuffer.T_http2pipeBuffer = (null : go._internal.net.http.Http_t_http2pipebuffer.T_http2pipeBuffer);
    public var _unread : go.GoInt = 0;
    public var _err : go.Error = (null : go.Error);
    public var _breakErr : go.Error = (null : go.Error);
    public var _donec : go.Chan<{ }> = (null : go.Chan<{ }>);
    public var _readFn : () -> Void = null;
    public function new(?_mu:go._internal.sync.Sync_mutex.Mutex, ?_c:go._internal.sync.Sync_cond.Cond, ?_b:go._internal.net.http.Http_t_http2pipebuffer.T_http2pipeBuffer, ?_unread:go.GoInt, ?_err:go.Error, ?_breakErr:go.Error, ?_donec:go.Chan<{ }>, ?_readFn:() -> Void) {
        if (_mu != null) this._mu = _mu;
        if (_c != null) this._c = _c;
        if (_b != null) this._b = _b;
        if (_unread != null) this._unread = _unread;
        if (_err != null) this._err = _err;
        if (_breakErr != null) this._breakErr = _breakErr;
        if (_donec != null) this._donec = _donec;
        if (_readFn != null) this._readFn = _readFn;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_mu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_c", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_conddotcond.__type__godot_internaldotsyncdotSync_conddotCond }, optional : false }, { name : "_b", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2pipebufferdott_http2pipebuffer.__type__godot_internaldotnetdothttpdotHttp_t_http2pipebufferdotT_http2pipeBuffer }, optional : false }, { name : "_unread", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }, { name : "_breakErr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }, { name : "_donec", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.chanType(0, { get : () -> go._internal.internal.reflect.GoType.structType([]) }) }, optional : false }, { name : "_readFn", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }])));
    public function __copy__() {
        return new T_http2pipe(_mu, _c, _b, _unread, _err, _breakErr, _donec, _readFn);
    }
}
