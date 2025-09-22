package go._internal.net.netip;
import go._internal.internal.bytealg.Bytealg;
import go._internal.errors.Errors;
import go._internal.strconv.Strconv;
import go._internal.internal.intern.Intern;
import go._internal.internal.itoa.Itoa;
import go._internal.math.bits.Bits;
class AddrPort_asInterface {
    @:keep
    public dynamic function unmarshalBinary(_b:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.unmarshalBinary(_b);
    @:keep
    public dynamic function marshalBinary():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.marshalBinary();
    @:keep
    public dynamic function unmarshalText(_text:go.Slice<go.GoUInt8>):go.Error return @:_0 __self__.value.unmarshalText(_text);
    @:keep
    public dynamic function marshalText():{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return @:_0 __self__.value.marshalText();
    @:keep
    public dynamic function appendTo(_b:go.Slice<go.GoUInt8>):go.Slice<go.GoUInt8> return @:_0 __self__.value.appendTo(_b);
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:keep
    public dynamic function isValid():Bool return @:_0 __self__.value.isValid();
    @:keep
    public dynamic function port():go.GoUInt16 return @:_0 __self__.value.port();
    @:keep
    public dynamic function addr():go._internal.net.netip.Netip_addr.Addr return @:_0 __self__.value.addr();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.net.netip.Netip_addrportpointer.AddrPortPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
