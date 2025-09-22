package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
class Name_asInterface {
    @:keep
    public dynamic function _unpackCompressed(_msg:go.Slice<go.GoUInt8>, _off:go.GoInt, _allowCompression:Bool):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._unpackCompressed(_msg, _off, _allowCompression);
    @:keep
    public dynamic function _unpack(_msg:go.Slice<go.GoUInt8>, _off:go.GoInt):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._unpack(_msg, _off);
    @:keep
    public dynamic function _pack(_msg:go.Slice<go.GoUInt8>, _compression:go.GoMap<go.GoString, go.GoInt>, _compressionOff:go.GoInt):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value._pack(_msg, _compression, _compressionOff);
    @:keep
    public dynamic function goString():go.GoString return @:_0 __self__.value.goString();
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_namepointer.NamePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
