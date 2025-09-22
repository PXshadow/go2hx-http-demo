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
@:structInit @:using(go._internal.net.http.Http_t_readwritecloserbody_static_extension.T_readWriteCloserBody_static_extension) @:using(go._internal.net.http.Http_t_readwritecloserbody_static_extension.T_readWriteCloserBody_static_extension) class T_readWriteCloserBody {
    @:optional
    public var __0 : go._internal.net.http.Http_t_incomparable.T_incomparable = new go._internal.net.http.Http_t_incomparable.T_incomparable(0, 0, ...[for (i in 0 ... 0) null]);
    public var _br : go.Ref<go._internal.bufio.Bufio_reader.Reader> = (null : go.Ref<go._internal.bufio.Bufio_reader.Reader>);
    @:embedded
    public var readWriteCloser : go._internal.io.Io_readwritecloser.ReadWriteCloser = (null : go._internal.io.Io_readwritecloser.ReadWriteCloser);
    public function new(?__0:go._internal.net.http.Http_t_incomparable.T_incomparable, ?_br:go.Ref<go._internal.bufio.Bufio_reader.Reader>, ?readWriteCloser:go._internal.io.Io_readwritecloser.ReadWriteCloser) {
        if (__0 != null) this.__0 = __0;
        if (_br != null) this._br = _br;
        if (readWriteCloser != null) this.readWriteCloser = readWriteCloser;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "__0", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdothttpdothttp_t_incomparabledott_incomparable.__type__godot_internaldotnetdothttpdotHttp_t_incomparabledotT_incomparable }, optional : false }, { name : "_br", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotbufiodotbufio_readerdotreader.__type__godot_internaldotbufiodotBufio_readerdotReader }) }, optional : false }, { name : "readWriteCloser", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readwritecloserdotreadwritecloser.__type__godot_internaldotiodotIo_readwritecloserdotReadWriteCloser }, optional : false }])));
    public var close(get, never) : () -> go.Error;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_close():() -> go.Error return @:check31 (this.readWriteCloser ?? throw "null pointer dereference").close;
    public var write(get, never) : go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; };
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_write():go.Slice<go.GoUInt8> -> { var _0 : go.GoInt; var _1 : go.Error; } return @:check31 (this.readWriteCloser ?? throw "null pointer dereference").write;
    public function __copy__() {
        return new T_readWriteCloserBody(__0, _br, readWriteCloser);
    }
}
