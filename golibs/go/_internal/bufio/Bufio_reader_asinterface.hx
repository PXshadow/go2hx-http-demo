package go._internal.bufio;
import go._internal.errors.Errors;
import go._internal.unicode.utf8.Utf8;
import go._internal.bytes.Bytes;
import go._internal.io.Io;
class Reader_asInterface {
    @:keep
    public dynamic function _writeBuf(_w:go._internal.io.Io_writer.Writer):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value._writeBuf(_w);
    @:keep
    public dynamic function writeTo(_w:go._internal.io.Io_writer.Writer):{ var _0 : go.GoInt64; var _1 : go.Error; } return @:_0 __self__.value.writeTo(_w);
    @:keep
    public dynamic function readString(_delim:go.GoUInt8):{ var _0 : go.GoString; var _1 : go.Error; } return @:_0 __self__.value.readString(_delim);
    @:keep
    public dynamic function readBytes(_delim:go.GoUInt8):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.readBytes(_delim);
    @:keep
    public dynamic function _collectFragments(_delim:go.GoUInt8):{ var _0 : go.Slice<go.Slice<go.GoUInt8>>; var _1 : go.Slice<go.GoUInt8>; var _2 : go.GoInt; var _3 : go.Error; } return @:_0 __self__.value._collectFragments(_delim);
    @:keep
    public dynamic function readLine():{ var _0 : go.Slice<go.GoUInt8>; var _1 : Bool; var _2 : go.Error; } return @:_0 __self__.value.readLine();
    @:keep
    public dynamic function readSlice(_delim:go.GoUInt8):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.readSlice(_delim);
    @:keep
    public dynamic function buffered():go.GoInt return @:_0 __self__.value.buffered();
    @:keep
    public dynamic function unreadRune():go.Error return @:_0 __self__.value.unreadRune();
    @:keep
    public dynamic function readRune():{ var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value.readRune();
    @:keep
    public dynamic function unreadByte():go.Error return @:_0 __self__.value.unreadByte();
    @:keep
    public dynamic function readByte():{ var _0 : go.GoUInt8; var _1 : go.Error; } return @:_0 __self__.value.readByte();
    @:keep
    public dynamic function read(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_p);
    @:keep
    public dynamic function discard(_n:go.GoInt):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.discard(_n);
    @:keep
    public dynamic function peek(_n:go.GoInt):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.peek(_n);
    @:keep
    public dynamic function _readErr():go.Error return @:_0 __self__.value._readErr();
    @:keep
    public dynamic function _fill():Void @:_0 __self__.value._fill();
    @:keep
    public dynamic function _reset(_buf:go.Slice<go.GoUInt8>, _r:go._internal.io.Io_reader.Reader):Void @:_0 __self__.value._reset(_buf, _r);
    @:keep
    public dynamic function reset(_r:go._internal.io.Io_reader.Reader):Void @:_0 __self__.value.reset(_r);
    @:keep
    public dynamic function size():go.GoInt return @:_0 __self__.value.size();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.bufio.Bufio_readerpointer.ReaderPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
