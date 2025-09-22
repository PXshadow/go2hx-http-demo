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
@:structInit @:using(go._internal.net.http.Http_t_http2framer_static_extension.T_http2Framer_static_extension) @:using(go._internal.net.http.Http_t_http2framer_static_extension.T_http2Framer_static_extension) class T_http2Framer {
    public var _r : go._internal.io.Io_reader.Reader = (null : go._internal.io.Io_reader.Reader);
    public var _lastFrame : go._internal.net.http.Http_t_http2frame.T_http2Frame = (null : go._internal.net.http.Http_t_http2frame.T_http2Frame);
    public var _errDetail : go.Error = (null : go.Error);
    public var _countError : go.GoString -> Void = null;
    public var _lastHeaderStream : go.GoUInt32 = 0;
    public var _maxReadSize : go.GoUInt32 = 0;
    public var _headerBuf : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(9, 9).__setNumber32__();
    public var _getReadBuf : go.GoUInt32 -> go.Slice<go.GoUInt8> = null;
    public var _readBuf : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var _maxWriteSize : go.GoUInt32 = 0;
    public var _w : go._internal.io.Io_writer.Writer = (null : go._internal.io.Io_writer.Writer);
    public var _wbuf : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public var allowIllegalWrites : Bool = false;
    public var allowIllegalReads : Bool = false;
    public var readMetaHeaders : go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder> = (null : go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder>);
    public var maxHeaderListSize : go.GoUInt32 = 0;
    public var _logReads : Bool = false;
    public var _logWrites : Bool = false;
    public var _debugFramer : go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer> = (null : go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>);
    public var _debugFramerBuf : go.Ref<go._internal.bytes.Bytes_buffer.Buffer> = (null : go.Ref<go._internal.bytes.Bytes_buffer.Buffer>);
    public var _debugReadLoggerf : (go.GoString, haxe.Rest<go.AnyInterface>) -> Void = null;
    public var _debugWriteLoggerf : (go.GoString, haxe.Rest<go.AnyInterface>) -> Void = null;
    public var _frameCache : go.Ref<go._internal.net.http.Http_t_http2framecache.T_http2frameCache> = (null : go.Ref<go._internal.net.http.Http_t_http2framecache.T_http2frameCache>);
    public function new(?_r:go._internal.io.Io_reader.Reader, ?_lastFrame:go._internal.net.http.Http_t_http2frame.T_http2Frame, ?_errDetail:go.Error, ?_countError:go.GoString -> Void, ?_lastHeaderStream:go.GoUInt32, ?_maxReadSize:go.GoUInt32, ?_headerBuf:go.GoArray<go.GoUInt8>, ?_getReadBuf:go.GoUInt32 -> go.Slice<go.GoUInt8>, ?_readBuf:go.Slice<go.GoUInt8>, ?_maxWriteSize:go.GoUInt32, ?_w:go._internal.io.Io_writer.Writer, ?_wbuf:go.Slice<go.GoUInt8>, ?allowIllegalWrites:Bool, ?allowIllegalReads:Bool, ?readMetaHeaders:go.Ref<_internal.golangdotorg.x.net.http2.hpack.Hpack_decoder.Decoder>, ?maxHeaderListSize:go.GoUInt32, ?_logReads:Bool, ?_logWrites:Bool, ?_debugFramer:go.Ref<go._internal.net.http.Http_t_http2framer.T_http2Framer>, ?_debugFramerBuf:go.Ref<go._internal.bytes.Bytes_buffer.Buffer>, ?_debugReadLoggerf:(go.GoString, haxe.Rest<go.AnyInterface>) -> Void, ?_debugWriteLoggerf:(go.GoString, haxe.Rest<go.AnyInterface>) -> Void, ?_frameCache:go.Ref<go._internal.net.http.Http_t_http2framecache.T_http2frameCache>) {
        if (_r != null) this._r = _r;
        if (_lastFrame != null) this._lastFrame = _lastFrame;
        if (_errDetail != null) this._errDetail = _errDetail;
        if (_countError != null) this._countError = _countError;
        if (_lastHeaderStream != null) this._lastHeaderStream = _lastHeaderStream;
        if (_maxReadSize != null) this._maxReadSize = _maxReadSize;
        if (_headerBuf != null) this._headerBuf = _headerBuf;
        if (_getReadBuf != null) this._getReadBuf = _getReadBuf;
        if (_readBuf != null) this._readBuf = _readBuf;
        if (_maxWriteSize != null) this._maxWriteSize = _maxWriteSize;
        if (_w != null) this._w = _w;
        if (_wbuf != null) this._wbuf = _wbuf;
        if (allowIllegalWrites != null) this.allowIllegalWrites = allowIllegalWrites;
        if (allowIllegalReads != null) this.allowIllegalReads = allowIllegalReads;
        if (readMetaHeaders != null) this.readMetaHeaders = readMetaHeaders;
        if (maxHeaderListSize != null) this.maxHeaderListSize = maxHeaderListSize;
        if (_logReads != null) this._logReads = _logReads;
        if (_logWrites != null) this._logWrites = _logWrites;
        if (_debugFramer != null) this._debugFramer = _debugFramer;
        if (_debugFramerBuf != null) this._debugFramerBuf = _debugFramerBuf;
        if (_debugReadLoggerf != null) this._debugReadLoggerf = _debugReadLoggerf;
        if (_debugWriteLoggerf != null) this._debugWriteLoggerf = _debugWriteLoggerf;
        if (_frameCache != null) this._frameCache = _frameCache;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([
{ name : "_r", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader }, optional : false },
{ name : "_lastFrame", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framedott_http2frame.__type__godot_internaldotnetdothttpdotHttp_t_http2framedotT_http2Frame }, optional : false },
{ name : "_errDetail", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false },
{ name : "_countError", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(string_kind)] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "_lastHeaderStream", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_maxReadSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_headerBuf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 9) }, optional : false },
{ name : "_getReadBuf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(false, { get : () -> [go._internal.internal.reflect.GoType.basic(uint32_kind)] }, { get : () -> [go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) })] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "_readBuf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "_maxWriteSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_w", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter }, optional : false },
{ name : "_wbuf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false },
{ name : "allowIllegalWrites", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "allowIllegalReads", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "readMetaHeaders", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_decoderdotdecoder.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_decoderdotDecoder }) }, optional : false },
{ name : "maxHeaderListSize", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false },
{ name : "_logReads", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_logWrites", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false },
{ name : "_debugFramer", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framerdott_http2framer.__type__godot_internaldotnetdothttpdotHttp_t_http2framerdotT_http2Framer }) }, optional : false },
{ name : "_debugFramerBuf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbytesdotbytes_bufferdotbuffer.__type__godot_internaldotbytesdotBytes_bufferdotBuffer }) }, optional : false },
{ name : "_debugReadLoggerf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(true, { get : () -> [go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) })] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "_debugWriteLoggerf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.signature(true, { get : () -> [go._internal.internal.reflect.GoType.basic(string_kind), go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.interfaceType(true, []) })] }, { get : () -> [] }, { get : () -> go._internal.internal.reflect.GoType.invalidType }) }, optional : false },
{ name : "_frameCache", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2framecachedott_http2framecache.__type__godot_internaldotnetdothttpdotHttp_t_http2framecachedotT_http2frameCache }) }, optional : false }])));
    public function __copy__() {
        return new T_http2Framer(
_r,
_lastFrame,
_errDetail,
_countError,
_lastHeaderStream,
_maxReadSize,
_headerBuf,
_getReadBuf,
_readBuf,
_maxWriteSize,
_w,
_wbuf,
allowIllegalWrites,
allowIllegalReads,
readMetaHeaders,
maxHeaderListSize,
_logReads,
_logWrites,
_debugFramer,
_debugFramerBuf,
_debugReadLoggerf,
_debugWriteLoggerf,
_frameCache);
    }
}
