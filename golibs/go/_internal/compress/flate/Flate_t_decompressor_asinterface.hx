package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
class T_decompressor_asInterface {
    @:keep
    public dynamic function reset(_r:go._internal.io.Io_reader.Reader, _dict:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.reset(_r, _dict);
    @:keep
    public dynamic function _makeReader(_r:go._internal.io.Io_reader.Reader):Void @:_0 __self__.value._makeReader(_r);
    @:keep
    public dynamic function _huffSym(_h:go.Ref<go._internal.compress.flate.Flate_t_huffmandecoder.T_huffmanDecoder>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._huffSym(_h);
    @:keep
    public dynamic function _moreBits():go.Error return @:_0 __self__.value._moreBits();
    @:keep
    public dynamic function _finishBlock():Void @:_0 __self__.value._finishBlock();
    @:keep
    public dynamic function _copyData():Void @:_0 __self__.value._copyData();
    @:keep
    public dynamic function _dataBlock():Void @:_0 __self__.value._dataBlock();
    @:keep
    public dynamic function _huffmanBlock():Void @:_0 __self__.value._huffmanBlock();
    @:keep
    public dynamic function _readHuffman():go.Error return @:_0 __self__.value._readHuffman();
    @:keep
    public dynamic function close():go.Error return @:_0 __self__.value.close();
    @:keep
    public dynamic function read(_b:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_b);
    @:keep
    public dynamic function _nextBlock():Void @:_0 __self__.value._nextBlock();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.compress.flate.Flate_t_decompressorpointer.T_decompressorPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
