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
@:structInit @:using(go._internal.net.http.Http_t_http2metaheadersframe_static_extension.T_http2MetaHeadersFrame_static_extension) @:using(go._internal.net.http.Http_t_http2metaheadersframe_static_extension.T_http2MetaHeadersFrame_static_extension) class T_http2MetaHeadersFrame {
    @:embedded
    public var _http2HeadersFrame : go.Ref<go._internal.net.http.Http_t_http2headersframe.T_http2HeadersFrame> = (null : go.Ref<go._internal.net.http.Http_t_http2headersframe.T_http2HeadersFrame>);
    public var fields : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField> = (null : go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>);
    public var truncated : Bool = false;
    public function new(?_http2HeadersFrame:go.Ref<go._internal.net.http.Http_t_http2headersframe.T_http2HeadersFrame>, ?fields:go.Slice<_internal.golangdotorg.x.net.http2.hpack.Hpack_headerfield.HeaderField>, ?truncated:Bool) {
        if (_http2HeadersFrame != null) this._http2HeadersFrame = _http2HeadersFrame;
        if (fields != null) this.fields = fields;
        if (truncated != null) this.truncated = truncated;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_http2HeadersFrame", embedded : true, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_http2headersframedott_http2headersframe.__type__godot_internaldotnetdothttpdotHttp_t_http2headersframedotT_http2HeadersFrame }) }, optional : false }, { name : "fields", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdothpack_headerfielddotheaderfield.__type___internaldotgolangdotorgdotxdotnetdothttp2dothpackdotHpack_headerfielddotHeaderField }) }, optional : false }, { name : "truncated", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public var hasPriority(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_hasPriority():() -> Bool return @:check32 this._http2HeadersFrame.hasPriority;
    public var header(get, never) : () -> go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_header():() -> go._internal.net.http.Http_t_http2frameheader.T_http2FrameHeader return @:check31 (this._http2HeadersFrame ?? throw "null pointer dereference").header;
    public var headerBlockFragment(get, never) : () -> go.Slice<go.GoUInt8>;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_headerBlockFragment():() -> go.Slice<go.GoUInt8> return @:check32 this._http2HeadersFrame.headerBlockFragment;
    public var headersEnded(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_headersEnded():() -> Bool return @:check32 this._http2HeadersFrame.headersEnded;
    public var streamEnded(get, never) : () -> Bool;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_streamEnded():() -> Bool return @:check32 this._http2HeadersFrame.streamEnded;
    public var string(get, never) : () -> go.GoString;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_string():() -> go.GoString return @:check31 (this._http2HeadersFrame ?? throw "null pointer dereference").string;
    public var _checkValid(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__checkValid():() -> Void return @:check32 this._http2HeadersFrame._checkValid;
    public var _invalidate(get, never) : () -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__invalidate():() -> Void return @:check32 this._http2HeadersFrame._invalidate;
    public var _writeDebug(get, never) : go.Ref<go._internal.bytes.Bytes_buffer.Buffer> -> Void;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get__writeDebug():go.Ref<go._internal.bytes.Bytes_buffer.Buffer> -> Void return @:check31 (this._http2HeadersFrame ?? throw "null pointer dereference")._writeDebug;
    public function __copy__() {
        return new T_http2MetaHeadersFrame(_http2HeadersFrame, fields, truncated);
    }
}
