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
@:structInit @:using(go._internal.net.http.Http_t_chunkwriter_static_extension.T_chunkWriter_static_extension) @:using(go._internal.net.http.Http_t_chunkwriter_static_extension.T_chunkWriter_static_extension) class T_chunkWriter {
    public var _res : go.Ref<go._internal.net.http.Http_t_response.T_response> = (null : go.Ref<go._internal.net.http.Http_t_response.T_response>);
    public var _header : go._internal.net.http.Http_header.Header = (null : go._internal.net.http.Http_header.Header);
    public var _wroteHeader : Bool = false;
    public var _chunking : Bool = false;
    public function new(?_res:go.Ref<go._internal.net.http.Http_t_response.T_response>, ?_header:go._internal.net.http.Http_header.Header, ?_wroteHeader:Bool, ?_chunking:Bool) {
        if (_res != null) this._res = _res;
        if (_header != null) this._header = _header;
        if (_wroteHeader != null) this._wroteHeader = _wroteHeader;
        if (_chunking != null) this._chunking = _chunking;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_res", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_responsedott_response.__type__godot_internaldotnetdothttpdotHttp_t_responsedotT_response }) }, optional : false }, { name : "_header", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_headerdotheader.__type__godot_internaldotnetdothttpdotHttp_headerdotHeader }, optional : false }, { name : "_wroteHeader", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_chunking", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new T_chunkWriter(_res, _header, _wroteHeader, _chunking);
    }
}
