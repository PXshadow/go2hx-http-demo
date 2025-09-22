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
@:structInit @:using(go._internal.net.http.Http_t_connreader_static_extension.T_connReader_static_extension) @:using(go._internal.net.http.Http_t_connreader_static_extension.T_connReader_static_extension) class T_connReader {
    public var _conn : go.Ref<go._internal.net.http.Http_t_conn.T_conn> = (null : go.Ref<go._internal.net.http.Http_t_conn.T_conn>);
    public var _mu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _hasByte : Bool = false;
    public var _byteBuf : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(1, 1).__setNumber32__();
    public var _cond : go.Ref<go._internal.sync.Sync_cond.Cond> = (null : go.Ref<go._internal.sync.Sync_cond.Cond>);
    public var _inRead : Bool = false;
    public var _aborted : Bool = false;
    public var _remain : go.GoInt64 = 0;
    public function new(?_conn:go.Ref<go._internal.net.http.Http_t_conn.T_conn>, ?_mu:go._internal.sync.Sync_mutex.Mutex, ?_hasByte:Bool, ?_byteBuf:go.GoArray<go.GoUInt8>, ?_cond:go.Ref<go._internal.sync.Sync_cond.Cond>, ?_inRead:Bool, ?_aborted:Bool, ?_remain:go.GoInt64) {
        if (_conn != null) this._conn = _conn;
        if (_mu != null) this._mu = _mu;
        if (_hasByte != null) this._hasByte = _hasByte;
        if (_byteBuf != null) this._byteBuf = _byteBuf;
        if (_cond != null) this._cond = _cond;
        if (_inRead != null) this._inRead = _inRead;
        if (_aborted != null) this._aborted = _aborted;
        if (_remain != null) this._remain = _remain;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_conn", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_conndott_conn.__type__godot_internaldotnetdothttpdotHttp_t_conndotT_conn }) }, optional : false }, { name : "_mu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_hasByte", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_byteBuf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 1) }, optional : false }, { name : "_cond", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_conddotcond.__type__godot_internaldotsyncdotSync_conddotCond }) }, optional : false }, { name : "_inRead", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_aborted", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_remain", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }])));
    public function __copy__() {
        return new T_connReader(_conn, _mu, _hasByte, _byteBuf, _cond, _inRead, _aborted, _remain);
    }
}
