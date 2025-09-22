package go._internal.encoding.base64;
import go._internal.encoding.binary.Binary;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
class Encoding_asInterface {
    @:keep
    public dynamic function decodedLen(_n:go.GoInt):go.GoInt return @:_0 __self__.value.decodedLen(_n);
    @:keep
    public dynamic function decode(_dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value.decode(_dst, _src);
    @:keep
    public dynamic function decodeString(_s:go.GoString):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.decodeString(_s);
    @:keep
    public dynamic function _decodeQuantum(_dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>, _si:go.GoInt):{ var _0 : go.GoInt; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value._decodeQuantum(_dst, _src, _si);
    @:keep
    public dynamic function encodedLen(_n:go.GoInt):go.GoInt return @:_0 __self__.value.encodedLen(_n);
    @:keep
    public dynamic function encodeToString(_src:go.Slice<go.GoUInt8>):go.GoString return @:_0 __self__.value.encodeToString(_src);
    @:keep
    public dynamic function encode(_dst:go.Slice<go.GoUInt8>, _src:go.Slice<go.GoUInt8>):Void @:_0 __self__.value.encode(_dst, _src);
    @:keep
    public dynamic function strict():go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding> return @:_0 __self__.value.strict();
    @:keep
    public dynamic function withPadding(_padding:go.GoInt32):go.Ref<go._internal.encoding.base64.Base64_encoding.Encoding> return @:_0 __self__.value.withPadding(_padding);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.encoding.base64.Base64_encodingpointer.EncodingPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
