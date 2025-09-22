package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
class Reader_asInterface {
    @:keep
    public dynamic function reset(_b:go.Slice<go.GoUInt8>):Void @:_0 __self__.value.reset(_b);
    @:keep
    public dynamic function writeTo(_w:go._internal.io.Io_writer.Writer):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value.writeTo(_w);
    @:keep
    public dynamic function seek(_offset:go.GoInt64, _whence:go.GoInt):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value.seek(_offset, _whence);
    @:keep
    public dynamic function unreadRune():go.Error return @:_0 __self__.value.unreadRune();
    @:keep
    public dynamic function readRune():{ var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value.readRune();
    @:keep
    public dynamic function unreadByte():go.Error return @:_0 __self__.value.unreadByte();
    @:keep
    public dynamic function readByte():{ var _0 : go.GoUInt8; var _1 : go.Error; } return @:_0 __self__.value.readByte();
    @:keep
    public dynamic function readAt(_b:go.Slice<go.GoUInt8>, _off:go.GoInt64):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.readAt(_b, _off);
    @:keep
    public dynamic function read(_b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_b);
    @:keep
    public dynamic function size():go.GoInt64 return @:_0 __self__.value.size();
    @:keep
    public dynamic function len():go.GoInt return @:_0 __self__.value.len();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.bytes.Bytes_readerpointer.ReaderPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
