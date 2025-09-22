package go._internal.bytes;
import go._internal.errors.Errors;
import go._internal.internal.bytealg.Bytealg;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.Unicode;
import go._internal.io.Io;
class Buffer_asInterface {
    @:keep
    public dynamic function readString(_delim:go.GoUInt8):{ var _0 : go.GoString; var _1 : go.Error; } return @:_0 __self__.value.readString(_delim);
    @:keep
    public dynamic function _readSlice(_delim:go.GoUInt8):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value._readSlice(_delim);
    @:keep
    public dynamic function readBytes(_delim:go.GoUInt8):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.readBytes(_delim);
    @:keep
    public dynamic function unreadByte():go.Error return @:_0 __self__.value.unreadByte();
    @:keep
    public dynamic function unreadRune():go.Error return @:_0 __self__.value.unreadRune();
    @:keep
    public dynamic function readRune():{ var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value.readRune();
    @:keep
    public dynamic function readByte():{ var _0 : go.GoUInt8; var _1 : go.Error; } return @:_0 __self__.value.readByte();
    @:keep
    public dynamic function next(_n:go.GoInt):go.Slice<go.GoUInt8> return @:_0 __self__.value.next(_n);
    @:keep
    public dynamic function read(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_p);
    @:keep
    public dynamic function writeRune(_r:go.GoInt32):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.writeRune(_r);
    @:keep
    public dynamic function writeByte(_c:go.GoUInt8):go.Error return @:_0 __self__.value.writeByte(_c);
    @:keep
    public dynamic function writeTo(_w:go._internal.io.Io_writer.Writer):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value.writeTo(_w);
    @:keep
    public dynamic function readFrom(_r:go._internal.io.Io_reader.Reader):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value.readFrom(_r);
    @:keep
    public dynamic function writeString(_s:go.GoString):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.writeString(_s);
    @:keep
    public dynamic function write(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_p);
    @:keep
    public dynamic function grow(_n:go.GoInt):Void @:_0 __self__.value.grow(_n);
    @:keep
    public dynamic function _grow(_n:go.GoInt):go.GoInt return @:_0 __self__.value._grow(_n);
    @:keep
    public dynamic function _tryGrowByReslice(_n:go.GoInt):{ var _0 : go.GoInt; var _1 : Bool; } return @:_0 __self__.value._tryGrowByReslice(_n);
    @:keep
    public dynamic function reset():Void @:_0 __self__.value.reset();
    @:keep
    public dynamic function truncate(_n:go.GoInt):Void @:_0 __self__.value.truncate(_n);
    @:keep
    public dynamic function available():go.GoInt return @:_0 __self__.value.available();
    @:keep
    public dynamic function cap():go.GoInt return @:_0 __self__.value.cap();
    @:keep
    public dynamic function len():go.GoInt return @:_0 __self__.value.len();
    @:keep
    public dynamic function _empty():Bool return @:_0 __self__.value._empty();
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:keep
    public dynamic function availableBuffer():go.Slice<go.GoUInt8> return @:_0 __self__.value.availableBuffer();
    @:keep
    public dynamic function bytes():go.Slice<go.GoUInt8> return @:_0 __self__.value.bytes();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.bytes.Bytes_bufferpointer.BufferPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
