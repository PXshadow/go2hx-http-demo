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
@:structInit @:using(go._internal.net.http.Http_t_canceltimerbody_static_extension.T_cancelTimerBody_static_extension) @:using(go._internal.net.http.Http_t_canceltimerbody_static_extension.T_cancelTimerBody_static_extension) class T_cancelTimerBody {
    public var _stop : () -> Void = null;
    public var _rc : go._internal.io.Io_readcloser.ReadCloser = (null : go._internal.io.Io_readcloser.ReadCloser);
    public var _reqDidTimeout : () -> Bool = null;
    public function new(?_stop:() -> Void, ?_rc:go._internal.io.Io_readcloser.ReadCloser, ?_reqDidTimeout:() -> Bool) {
        if (_stop != null) this._stop = _stop;
        if (_rc != null) this._rc = _rc;
        if (_reqDidTimeout != null) this._reqDidTimeout = _reqDidTimeout;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_stop", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }, { name : "_rc", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser }, optional : false }, { name : "_reqDidTimeout", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [] }, { get : () -> [go._internal.internal.reflect.GoType.basic(bool_kind)] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false }])));
    public function __copy__() {
        return new T_cancelTimerBody(_stop, _rc, _reqDidTimeout);
    }
}
