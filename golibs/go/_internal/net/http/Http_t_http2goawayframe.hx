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
@:structInit @:using(go._internal.net.http.Http_t_http2goawayframe_static_extension.T_http2GoAwayFrame_static_extension) @:using(go._internal.net.http.Http_t_http2goawayframe_static_extension.T_http2GoAwayFrame_static_extension) class T_http2GoAwayFrame {
    @:embedded
    public var _http2FrameHeader : go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader = ({} : go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader);
    public var lastStreamID : go.GoUInt32 = 0;
    public var errCode : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode = ((0 : go.GoUInt32) : go._internal.net.http.Http_t_http2errcode.T_http2ErrCode);
    public var _debugData : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public function new(?_http2FrameHeader:go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader, ?lastStreamID:go.GoUInt32, ?errCode:go._internal.net.http.Http_t_http2errcode.T_http2ErrCode, ?_debugData:go.Slice<go.GoUInt8>) {
        if (_http2FrameHeader != null) this._http2FrameHeader = _http2FrameHeader;
        if (lastStreamID != null) this.lastStreamID = lastStreamID;
        if (errCode != null) this.errCode = errCode;
        if (_debugData != null) this._debugData = _debugData;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_http2FrameHeader", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2frameheaderdott_http2frameheader.__type__godot_internaldotnetdothttpdotHttp_t_http2frameheaderdotT_http2FrameHeader }, optional : false }, { name : "lastStreamID", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "errCode", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2errcodedott_http2errcode.__type__godot_internaldotnetdothttpdotHttp_t_http2errcodedotT_http2ErrCode }, optional : false }, { name : "_debugData", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }])));
    public var header(get, never) : () -> go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_header():() -> go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader return @:check31 (this._http2FrameHeader ?? throw "null pointer dereference").header;
    public var string(get, never) : () -> go.GoString;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_string():() -> go.GoString return @:check31 (this._http2FrameHeader ?? throw "null pointer dereference").string;
    public var _checkValid(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__checkValid():() -> Void return @:check32 this._http2FrameHeader._checkValid;
    public var _invalidate(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__invalidate():() -> Void return @:check32 this._http2FrameHeader._invalidate;
    public var _writeDebug(get, never) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer> -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__writeDebug():go.Ref<go._internal.bytes.Bytes_buffer.Buffer> -> Void return @:check31 (this._http2FrameHeader ?? throw "null pointer dereference")._writeDebug;
    public function __copy__() {
        return new T_http2GoAwayFrame(_http2FrameHeader, lastStreamID, errCode, _debugData);
    }
}
