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
@:structInit @:using(go._internal.net.http.Http_t_gzipreader_static_extension.T_gzipReader_static_extension) @:using(go._internal.net.http.Http_t_gzipreader_static_extension.T_gzipReader_static_extension) class T_gzipReader {
    @:optional
    public var __0 : go._internal.net.http.Http_t_incomparable.T_incomparable = new go._internal.net.http.Http_t_incomparable.T_incomparable(0, 0, ...[for (i in 0 ... 0) null]);
    public var _body : go.Ref<go._internal.net.http.Http_t_bodyeofsignal.T_bodyEOFSignal> = (null : go.Ref<go._internal.net.http.Http_t_bodyeofsignal.T_bodyEOFSignal>);
    public var _zr : go.Ref<go._internal.compress.gzip.Gzip_reader.Reader> = (null : go.Ref<go._internal.compress.gzip.Gzip_reader.Reader>);
    public var _zerr : go.Error = (null : go.Error);
    public function new(?__0:go._internal.net.http.Http_t_incomparable.T_incomparable, ?_body:go.Ref<go._internal.net.http.Http_t_bodyeofsignal.T_bodyEOFSignal>, ?_zr:go.Ref<go._internal.compress.gzip.Gzip_reader.Reader>, ?_zerr:go.Error) {
        if (__0 != null) this.__0 = __0;
        if (_body != null) this._body = _body;
        if (_zr != null) this._zr = _zr;
        if (_zerr != null) this._zerr = _zerr;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "__0", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_incomparabledott_incomparable.__type__godot_internaldotnetdothttpdotHttp_t_incomparabledotT_incomparable }, optional : false }, { name : "_body", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_bodyeofsignaldott_bodyeofsignal.__type__godot_internaldotnetdothttpdotHttp_t_bodyeofsignaldotT_bodyEOFSignal }) }, optional : false }, { name : "_zr", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotgzipdotgzip_readerdotreader.__type__godot_internaldotcompressdotgzipdotGzip_readerdotReader }) }, optional : false }, { name : "_zerr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public function __copy__() {
        return new T_gzipReader(__0, _body, _zr, _zerr);
    }
}
