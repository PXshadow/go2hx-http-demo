package go._internal.compress.gzip;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.hash.crc32.Crc32;
import go._internal.time.Time;
import go._internal.compress.flate.Flate;
@:structInit @:using(go._internal.compress.gzip.Gzip_writer_static_extension.Writer_static_extension) @:using(go._internal.compress.gzip.Gzip_writer_static_extension.Writer_static_extension) class Writer {
    @:embedded
    public var header : go._internal.compress.gzip.Gzip_header.Header = ({} : go._internal.compress.gzip.Gzip_header.Header);
    public var _w : go._internal.io.Io_writer.Writer = (null : go._internal.io.Io_writer.Writer);
    public var _level : go.GoInt = 0;
    public var _wroteHeader : Bool = false;
    public var _compressor : go.Ref<go._internal.compress.flate.Flate_writer.Writer> = (null : go.Ref<go._internal.compress.flate.Flate_writer.Writer>);
    public var _digest : go.GoUInt32 = 0;
    public var _size : go.GoUInt32 = 0;
    public var _closed : Bool = false;
    public var _buf : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(10, 10).__setNumber32__();
    public var _err : go.Error = (null : go.Error);
    public function new(?header:go._internal.compress.gzip.Gzip_header.Header, ?_w:go._internal.io.Io_writer.Writer, ?_level:go.GoInt, ?_wroteHeader:Bool, ?_compressor:go.Ref<go._internal.compress.flate.Flate_writer.Writer>, ?_digest:go.GoUInt32, ?_size:go.GoUInt32, ?_closed:Bool, ?_buf:go.GoArray<go.GoUInt8>, ?_err:go.Error) {
        if (header != null) this.header = header;
        if (_w != null) this._w = _w;
        if (_level != null) this._level = _level;
        if (_wroteHeader != null) this._wroteHeader = _wroteHeader;
        if (_compressor != null) this._compressor = _compressor;
        if (_digest != null) this._digest = _digest;
        if (_size != null) this._size = _size;
        if (_closed != null) this._closed = _closed;
        if (_buf != null) this._buf = _buf;
        if (_err != null) this._err = _err;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "header", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotgzipdotgzip_headerdotheader.__type__godot_internaldotcompressdotgzipdotGzip_headerdotHeader }, optional : false }, { name : "_w", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_writerdotwriter.__type__godot_internaldotiodotIo_writerdotWriter }, optional : false }, { name : "_level", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "_wroteHeader", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_compressor", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_writerdotwriter.__type__godot_internaldotcompressdotflatedotFlate_writerdotWriter }) }, optional : false }, { name : "_digest", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "_size", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "_closed", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }, { name : "_buf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 10) }, optional : false }, { name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }])));
    public function __copy__() {
        return new Writer(header, _w, _level, _wroteHeader, _compressor, _digest, _size, _closed, _buf, _err);
    }
}
