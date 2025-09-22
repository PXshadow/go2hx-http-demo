package go._internal.compress.gzip;
import go._internal.errors.Errors;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.bufio.Bufio;
import go._internal.hash.crc32.Crc32;
import go._internal.time.Time;
import go._internal.compress.flate.Flate;
class Writer_asInterface {
    @:keep
    public dynamic function close():go.Error return @:_0 __self__.value.close();
    @:keep
    public dynamic function flush():go.Error return @:_0 __self__.value.flush();
    @:keep
    public dynamic function write(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_p);
    @:keep
    public dynamic function _writeString(_s:go.GoString):go.Error return @:_0 __self__.value._writeString(_s);
    @:keep
    public dynamic function _writeBytes(_b:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value._writeBytes(_b);
    @:keep
    public dynamic function reset(_w:go._internal.io.Io_writer.Writer):Void @:_0 __self__.value.reset(_w);
    @:keep
    public dynamic function _init(_w:go._internal.io.Io_writer.Writer, _level:go.GoInt):Void @:_0 __self__.value._init(_w, _level);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.compress.gzip.Gzip_writerpointer.WriterPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
