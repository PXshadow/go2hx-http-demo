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
@:structInit @:using(go._internal.net.http.Http_t_http2frameheader_static_extension.T_http2FrameHeader_static_extension) @:using(go._internal.net.http.Http_t_http2frameheader_static_extension.T_http2FrameHeader_static_extension) class T_http2FrameHeader {
    public var _valid : Bool = false;
    public var type : go._internal.net.http.Http_t_http2frametype.T_http2FrameType = ((0 : go.GoUInt8) : go._internal.net.http.Http_t_http2frametype.T_http2FrameType);
    public var flags : go._internal.net.http.Http_t_http2flags.T_http2Flags = ((0 : go.GoUInt8) : go._internal.net.http.Http_t_http2flags.T_http2Flags);
    public var length_ : go.GoUInt32 = 0;
    public var streamID : go.GoUInt32 = 0;
    public function new(?_valid:Bool, ?type:go._internal.net.http.Http_t_http2frametype.T_http2FrameType, ?flags:go._internal.net.http.Http_t_http2flags.T_http2Flags, ?length_:go.GoUInt32, ?streamID:go.GoUInt32) {
        if (_valid != null) this._valid = _valid;
        if (type != null) this.type = type;
        if (flags != null) this.flags = flags;
        if (length_ != null) this.length_ = length_;
        if (streamID != null) this.streamID = streamID;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_valid", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "type", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2frametypedott_http2frametype.__type__godot_internaldotnetdothttpdotHttp_t_http2frametypedotT_http2FrameType }, optional : false }, { name : "flags", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2flagsdott_http2flags.__type__godot_internaldotnetdothttpdotHttp_t_http2flagsdotT_http2Flags }, optional : false }, { name : "length_", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "streamID", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }])));
    public function __copy__() {
        return new T_http2FrameHeader(_valid, type, flags, length_, streamID);
    }
}
