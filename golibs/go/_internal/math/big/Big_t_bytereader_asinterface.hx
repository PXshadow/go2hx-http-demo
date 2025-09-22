package go._internal.math.big;
import go._internal.errors.Errors;
import go._internal.math.bits.Bits;
import go._internal.math.Math;
import go._internal.strconv.Strconv;
import go._internal.fmt.Fmt;
import go._internal.encoding.binary.Binary;
import go._internal.strings.Strings;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.math.rand.Rand;
class T_byteReader_asInterface {
    @:keep
    public dynamic function unreadByte():go.Error return @:_0 __self__.value.unreadByte();
    @:keep
    public dynamic function readByte():{ var _0 : go.GoUInt8; var _1 : go.Error; } return @:_0 __self__.value.readByte();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function width():{ var _0 : go.GoInt; var _1 : Bool; } return @:_0 __self__.value.width();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function unreadRune():go.Error return @:_0 __self__.value.unreadRune();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function token(_0:Bool, _1:go.GoInt32 -> Bool):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.token(_0, _1);
    @:embedded
    @:embeddededffieldsffun
    public dynamic function skipSpace():Void @:_0 __self__.value.skipSpace();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function readRune():{ var _0 : go.GoInt32; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value.readRune();
    @:embedded
    @:embeddededffieldsffun
    public dynamic function read(_0:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.read(_0);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.math.big.Big_t_bytereaderpointer.T_byteReaderPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
