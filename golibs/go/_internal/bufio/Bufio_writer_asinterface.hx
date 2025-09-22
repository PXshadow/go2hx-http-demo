package go._internal.bufio;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
class Writer_asInterface {
    @:keep
    public dynamic function readFrom(_r:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value.readFrom(_r);
    @:keep
    public dynamic function writeString(_s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.writeString(_s);
    @:keep
    public dynamic function writeRune(_r:go.GoInt32):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.writeRune(_r);
    @:keep
    public dynamic function writeByte(_c:go.GoUInt8):go.Error return @:_0 __self__.value.writeByte(_c);
    @:keep
    public dynamic function write(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_p);
    @:keep
    public dynamic function buffered():go.GoInt return @:_0 __self__.value.buffered();
    @:keep
    public dynamic function availableBuffer():go.Slice<go.GoUInt8> return @:_0 __self__.value.availableBuffer();
    @:keep
    public dynamic function available():go.GoInt return @:_0 __self__.value.available();
    @:keep
    public dynamic function flush():go.Error return @:_0 __self__.value.flush();
    @:keep
    public dynamic function reset(_w:go._internal.io.Io_writer.Writer):Void @:_0 __self__.value.reset(_w);
    @:keep
    public dynamic function size():go.GoInt return @:_0 __self__.value.size();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.bufio.Bufio_writerpointer.WriterPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
