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
@:structInit @:using(go._internal.net.http.Http_t_http2clientconnstate_static_extension.T_http2ClientConnState_static_extension) @:using(go._internal.net.http.Http_t_http2clientconnstate_static_extension.T_http2ClientConnState_static_extension) class T_http2ClientConnState {
    public var closed : Bool = false;
    public var closing : Bool = false;
    public var streamsActive : go.GoInt = 0;
    public var streamsReserved : go.GoInt = 0;
    public var streamsPending : go.GoInt = 0;
    public var maxConcurrentStreams : go.GoUInt32 = 0;
    public var lastIdle : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    public function new(?closed:Bool, ?closing:Bool, ?streamsActive:go.GoInt, ?streamsReserved:go.GoInt, ?streamsPending:go.GoInt, ?maxConcurrentStreams:go.GoUInt32, ?lastIdle:go._internal.time.Time_time.Time) {
        if (closed != null) this.closed = closed;
        if (closing != null) this.closing = closing;
        if (streamsActive != null) this.streamsActive = streamsActive;
        if (streamsReserved != null) this.streamsReserved = streamsReserved;
        if (streamsPending != null) this.streamsPending = streamsPending;
        if (maxConcurrentStreams != null) this.maxConcurrentStreams = maxConcurrentStreams;
        if (lastIdle != null) this.lastIdle = lastIdle;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "closed", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "closing", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "streamsActive", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "streamsReserved", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "streamsPending", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "maxConcurrentStreams", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "lastIdle", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false }])));
    public function __copy__() {
        return new T_http2ClientConnState(closed, closing, streamsActive, streamsReserved, streamsPending, maxConcurrentStreams, lastIdle);
    }
}
