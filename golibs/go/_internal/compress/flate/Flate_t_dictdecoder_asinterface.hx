package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
class T_dictDecoder_asInterface {
    @:keep
    public dynamic function _readFlush():go.Slice<go.GoUInt8> return @:_0 __self__.value._readFlush();
    @:keep
    public dynamic function _tryWriteCopy(_dist:go.GoInt, _length:go.GoInt):go.GoInt return @:_0 __self__.value._tryWriteCopy(_dist, _length);
    @:keep
    public dynamic function _writeCopy(_dist:go.GoInt, _length:go.GoInt):go.GoInt return @:_0 __self__.value._writeCopy(_dist, _length);
    @:keep
    public dynamic function _writeByte(_c:go.GoUInt8):Void @:_0 __self__.value._writeByte(_c);
    @:keep
    public dynamic function _writeMark(_cnt:go.GoInt):Void @:_0 __self__.value._writeMark(_cnt);
    @:keep
    public dynamic function _writeSlice():go.Slice<go.GoUInt8> return @:_0 __self__.value._writeSlice();
    @:keep
    public dynamic function _availWrite():go.GoInt return @:_0 __self__.value._availWrite();
    @:keep
    public dynamic function _availRead():go.GoInt return @:_0 __self__.value._availRead();
    @:keep
    public dynamic function _histSize():go.GoInt return @:_0 __self__.value._histSize();
    @:keep
    public dynamic function _init(_size:go.GoInt, _dict:go.Slice<go.GoUInt8>):Void @:_0 __self__.value._init(_size, _dict);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.compress.flate.Flate_t_dictdecoderpointer.T_dictDecoderPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
