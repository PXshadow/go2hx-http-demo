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
@:structInit @:using(go._internal.net.http.Http_t_body_static_extension.T_body_static_extension) @:using(go._internal.net.http.Http_t_body_static_extension.T_body_static_extension) class T_body {
    public var _src : go._internal.io.Io_reader.Reader = (null : go._internal.io.Io_reader.Reader);
    public var _hdr : go.AnyInterface = (null : go.AnyInterface);
    public var _r : go.Ref<go._internal.bufio.Bufio_reader.Reader> = (null : go.Ref<go._internal.bufio.Bufio_reader.Reader>);
    public var _closing : Bool = false;
    public var _doEarlyClose : Bool = false;
    public var _mu : go._internal.sync.Sync_mutex.Mutex = ({} : go._internal.sync.Sync_mutex.Mutex);
    public var _sawEOF : Bool = false;
    public var _closed : Bool = false;
    public var _earlyClose : Bool = false;
    public var _onHitEOF : () -> Void = null;
    public function new(?_src:go._internal.io.Io_reader.Reader, ?_hdr:go.AnyInterface, ?_r:go.Ref<go._internal.bufio.Bufio_reader.Reader>, ?_closing:Bool, ?_doEarlyClose:Bool, ?_mu:go._internal.sync.Sync_mutex.Mutex, ?_sawEOF:Bool, ?_closed:Bool, ?_earlyClose:Bool, ?_onHitEOF:() -> Void) {
        if (_src != null) this._src = _src;
        if (_hdr != null) this._hdr = _hdr;
        if (_r != null) this._r = _r;
        if (_closing != null) this._closing = _closing;
        if (_doEarlyClose != null) this._doEarlyClose = _doEarlyClose;
        if (_mu != null) this._mu = _mu;
        if (_sawEOF != null) this._sawEOF = _sawEOF;
        if (_closed != null) this._closed = _closed;
        if (_earlyClose != null) this._earlyClose = _earlyClose;
        if (_onHitEOF != null) this._onHitEOF = _onHitEOF;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_src", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader }, optional : false }, { name : "_hdr", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) }, optional : false }, { name : "_r", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader }) }, optional : false }, { name : "_closing", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_doEarlyClose", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_mu", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotsync_mutexdotmutex.__type__godot_internaldotsyncdotSync_mutexdotMutex }, optional : false }, { name : "_sawEOF", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_closed", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_earlyClose", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_onHitEOF", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }])));
    public function __copy__() {
        return new T_body(_src, _hdr, _r, _closing, _doEarlyClose, _mu, _sawEOF, _closed, _earlyClose, _onHitEOF);
    }
}
