package go._internal.mime.multipart;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.strings.Strings;
import go._internal.bufio.Bufio;
import go._internal.mime.quotedprintable.Quotedprintable;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
import go._internal.crypto.rand.Rand;
import go._internal.fmt.Fmt;
import go._internal.os.Os;
import go._internal.path.filepath.Filepath;
import go._internal.mime.Mime;
import go._internal.net.textproto.Textproto;
import go._internal.sort.Sort;
@:structInit @:using(go._internal.mime.multipart.Multipart_part_static_extension.Part_static_extension) @:using(go._internal.mime.multipart.Multipart_part_static_extension.Part_static_extension) class Part {
    public var header : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader = (null : go._internal.net.textproto.Textproto_mimeheader.MIMEHeader);
    public var _mr : go.Ref<go._internal.mime.multipart.Multipart_reader.Reader> = (null : go.Ref<go._internal.mime.multipart.Multipart_reader.Reader>);
    public var _disposition : go.GoString = "";
    public var _dispositionParams : go.GoMap<go.GoString, go.GoString> = (null : go.GoMap<go.GoString, go.GoString>);
    public var _r : go._internal.io.Io_reader.Reader = (null : go._internal.io.Io_reader.Reader);
    public var _n : go.GoInt = 0;
    public var _total : go.GoInt64 = 0;
    public var _err : go.Error = (null : go.Error);
    public var _readErr : go.Error = (null : go.Error);
    public function new(?header:go._internal.net.textproto.Textproto_mimeheader.MIMEHeader, ?_mr:go.Ref<go._internal.mime.multipart.Multipart_reader.Reader>, ?_disposition:go.GoString, ?_dispositionParams:go.GoMap<go.GoString, go.GoString>, ?_r:go._internal.io.Io_reader.Reader, ?_n:go.GoInt, ?_total:go.GoInt64, ?_err:go.Error, ?_readErr:go.Error) {
        if (header != null) this.header = header;
        if (_mr != null) this._mr = _mr;
        if (_disposition != null) this._disposition = _disposition;
        if (_dispositionParams != null) this._dispositionParams = _dispositionParams;
        if (_r != null) this._r = _r;
        if (_n != null) this._n = _n;
        if (_total != null) this._total = _total;
        if (_err != null) this._err = _err;
        if (_readErr != null) this._readErr = _readErr;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "header", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotnetdottextprotodottextproto_mimeheaderdotmimeheader.__type__godot_internaldotnetdottextprotodotTextproto_mimeheaderdotMIMEHeader }, optional : false }, { name : "_mr", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmimedotmultipartdotmultipart_readerdotreader.__type__godot_internaldotmimedotmultipartdotMultipart_readerdotReader }) }, optional : false }, { name : "_disposition", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }, { name : "_dispositionParams", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.mapType({ get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }) }, optional : false }, { name : "_r", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readerdotreader.__type__godot_internaldotiodotIo_readerdotReader }, optional : false }, { name : "_n", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_total", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int64_kind) }, optional : false }, { name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }, { name : "_readErr", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public function __copy__() {
        return new Part(header, _mr, _disposition, _dispositionParams, _r, _n, _total, _err, _readErr);
    }
}
