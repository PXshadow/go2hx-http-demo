package go._internal.mime.quotedprintable;
import go._internal.bufio.Bufio;
import go._internal.fmt.Fmt;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
class Writer_asInterface {
    @:keep
    public dynamic function _flush():go.Error return @:_0 __self__.value._flush();
    @:keep
    public dynamic function _insertCRLF():go.Error return @:_0 __self__.value._insertCRLF();
    @:keep
    public dynamic function _insertSoftLineBreak():go.Error return @:_0 __self__.value._insertSoftLineBreak();
    @:keep
    public dynamic function _checkLastByte():go.Error return @:_0 __self__.value._checkLastByte();
    @:keep
    public dynamic function _encode(_b:go.GoUInt8):go.Error return @:_0 __self__.value._encode(_b);
    @:keep
    public dynamic function _write(_p:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value._write(_p);
    @:keep
    public dynamic function close():go.Error return @:_0 __self__.value.close();
    @:keep
    public dynamic function write(_p:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.write(_p);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.mime.quotedprintable.Quotedprintable_writerpointer.WriterPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
