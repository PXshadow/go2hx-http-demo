package go._internal.compress.gzip;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.hash.crc32.Crc32;
import go._internal.time.Time;
import go._internal.compress.flate.Flate;
class Reader_asInterface {
    @:keep
    public dynamic function close():go.Error return @:_0 __self__.value.close();
    @:keep
    public dynamic function read(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_p);
    @:keep
    public dynamic function _readHeader():{ var _0 : go._internal.compress.gzip.Gzip_header.Header; var _1 : go.Error; } return @:_0 __self__.value._readHeader();
    @:keep
    public dynamic function _readString():{ var _0 : go.GoString; var _1 : go.Error; } return @:_0 __self__.value._readString();
    @:keep
    public dynamic function multistream(_ok:Bool):Void @:_0 __self__.value.multistream(_ok);
    @:keep
    public dynamic function reset(_r:go._internal.io.Io_reader.Reader):go.Error return @:_0 __self__.value.reset(_r);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.compress.gzip.Gzip_readerpointer.ReaderPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
