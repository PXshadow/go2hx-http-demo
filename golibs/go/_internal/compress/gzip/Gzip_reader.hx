package go._internal.compress.gzip;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.hash.crc32.Crc32;
import go._internal.time.Time;
import go._internal.compress.flate.Flate;
@:structInit @:using(go._internal.compress.gzip.Gzip_reader_static_extension.Reader_static_extension) @:using(go._internal.compress.gzip.Gzip_reader_static_extension.Reader_static_extension) class Reader {
    @:embedded
    public var header : go._internal.compress.gzip.Gzip_header.Header = ({} : go._internal.compress.gzip.Gzip_header.Header);
    public var _r : go._internal.compress.flate.Flate_reader.Reader = (null : go._internal.compress.flate.Flate_reader.Reader);
    public var _decompressor : go._internal.io.Io_readcloser.ReadCloser = (null : go._internal.io.Io_readcloser.ReadCloser);
    public var _digest : go.GoUInt32 = 0;
    public var _size : go.GoUInt32 = 0;
    public var _buf : go.GoArray<go.GoUInt8> = new go.GoArray<go.GoUInt8>(512, 512).__setNumber32__();
    public var _err : go.Error = (null : go.Error);
    public var _multistream : Bool = false;
    public function new(?header:go._internal.compress.gzip.Gzip_header.Header, ?_r:go._internal.compress.flate.Flate_reader.Reader, ?_decompressor:go._internal.io.Io_readcloser.ReadCloser, ?_digest:go.GoUInt32, ?_size:go.GoUInt32, ?_buf:go.GoArray<go.GoUInt8>, ?_err:go.Error, ?_multistream:Bool) {
        if (header != null) this.header = header;
        if (_r != null) this._r = _r;
        if (_decompressor != null) this._decompressor = _decompressor;
        if (_digest != null) this._digest = _digest;
        if (_size != null) this._size = _size;
        if (_buf != null) this._buf = _buf;
        if (_err != null) this._err = _err;
        if (_multistream != null) this._multistream = _multistream;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "header", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotgzipdotgzip_headerdotheader.__type__godot_internaldotcompressdotgzipdotGzip_headerdotHeader }, optional : false }, { name : "_r", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcompressdotflatedotflate_readerdotreader.__type__godot_internaldotcompressdotflatedotFlate_readerdotReader }, optional : false }, { name : "_decompressor", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotiodotio_readcloserdotreadcloser.__type__godot_internaldotiodotIo_readcloserdotReadCloser }, optional : false }, { name : "_digest", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "_size", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(uint32_kind) }, optional : false }, { name : "_buf", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.arrayType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }, 512) }, optional : false }, { name : "_err", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godoterror.__type__godotError }, optional : false }, { name : "_multistream", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(bool_kind) }, optional : false }])));
    public function __copy__() {
        return new Reader(header, _r, _decompressor, _digest, _size, _buf, _err, _multistream);
    }
}
