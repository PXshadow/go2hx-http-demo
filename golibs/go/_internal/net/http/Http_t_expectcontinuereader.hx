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
@:structInit @:using(go._internal.net.http.Http_t_expectcontinuereader_static_extension.T_expectContinueReader_static_extension) @:using(go._internal.net.http.Http_t_expectcontinuereader_static_extension.T_expectContinueReader_static_extension) class T_expectContinueReader {
    public var _resp : go.Ref<go._internal.net.http.Http_t_response.T_response> = (null : go.Ref<go._internal.net.http.Http_t_response.T_response>);
    public var _readCloser : go._internal.io.Io_readcloser.ReadCloser = (null : go._internal.io.Io_readcloser.ReadCloser);
    public var _closed : go._internal.sync.atomic_.Atomic__bool_.Bool_ = ({} : go._internal.sync.atomic_.Atomic__bool_.Bool_);
    public var _sawEOF : go._internal.sync.atomic_.Atomic__bool_.Bool_ = ({} : go._internal.sync.atomic_.Atomic__bool_.Bool_);
    public function new(?_resp:go.Ref<go._internal.net.http.Http_t_response.T_response>, ?_readCloser:go._internal.io.Io_readcloser.ReadCloser, ?_closed:go._internal.sync.atomic_.Atomic__bool_.Bool_, ?_sawEOF:go._internal.sync.atomic_.Atomic__bool_.Bool_) {
        if (_resp != null) this._resp = _resp;
        if (_readCloser != null) this._readCloser = _readCloser;
        if (_closed != null) this._closed = _closed;
        if (_sawEOF != null) this._sawEOF = _sawEOF;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_resp", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_responsedott_response.__type__godot_internaldotnetdothttpdotHttp_t_responsedotT_response }) }, optional : false }, { name : "_readCloser", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser }, optional : false }, { name : "_closed", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__bool_dotbool_.__type__godot_internaldotsyncdotatomic_dotAtomic__bool_dotBool_ }, optional : false }, { name : "_sawEOF", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__bool_dotbool_.__type__godot_internaldotsyncdotatomic_dotAtomic__bool_dotBool_ }, optional : false }])));
    public function __copy__() {
        return new T_expectContinueReader(_resp, _readCloser, _closed, _sawEOF);
    }
}
