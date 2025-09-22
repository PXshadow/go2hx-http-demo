package go._internal.compress.flate;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.io.Io;
import go._internal.fmt.Fmt;
import go._internal.strconv.Strconv;
import go._internal.bufio.Bufio;
import go._internal.sort.Sort;
class T_huffmanEncoder_asInterface {
    @:keep
    public dynamic function _generate(_freq:go.Slice<go.GoInt32>, _maxBits:go.GoInt32):Void @:_0 __self__.value._generate(_freq, _maxBits);
    @:keep
    public dynamic function _assignEncodingAndSize(_bitCount:go.Slice<go.GoInt32>, _list:go.Slice<go._internal.compress.flate.Flate_t_literalnode.T_literalNode>):Void @:_0 __self__.value._assignEncodingAndSize(_bitCount, _list);
    @:keep
    public dynamic function _bitCounts(_list:go.Slice<go._internal.compress.flate.Flate_t_literalnode.T_literalNode>, _maxBits:go.GoInt32):go.Slice<go.GoInt32> return @:_0 __self__.value._bitCounts(_list, _maxBits);
    @:keep
    public dynamic function _bitLength(_freq:go.Slice<go.GoInt32>):go.GoInt return @:_0 __self__.value._bitLength(_freq);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.compress.flate.Flate_t_huffmanencoderpointer.T_huffmanEncoderPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
