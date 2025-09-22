package _internal.golangdotorg.x.net.dns.dnsmessage;
import go._internal.errors.Errors;
class ResourceHeader_asInterface {
    @:keep
    public dynamic function extendedRCode(_rcode:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_rcode.RCode):_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_rcode.RCode return @:_0 __self__.value.extendedRCode(_rcode);
    @:keep
    public dynamic function dNSSECAllowed():Bool return @:_0 __self__.value.dNSSECAllowed();
    @:keep
    public dynamic function setEDNS0(_udpPayloadLen:go.GoInt, _extRCode:_internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_rcode.RCode, _dnssecOK:Bool):go.Error return @:_0 __self__.value.setEDNS0(_udpPayloadLen, _extRCode, _dnssecOK);
    @:keep
    public dynamic function _fixLen(_msg:go.Slice<go.GoUInt8>, _lenOff:go.GoInt, _preLen:go.GoInt):go.Error return @:_0 __self__.value._fixLen(_msg, _lenOff, _preLen);
    @:keep
    public dynamic function _unpack(_msg:go.Slice<go.GoUInt8>, _off:go.GoInt):{ var _0 : go.GoInt; var _1 : go.Error; } return @:_0 __self__.value._unpack(_msg, _off);
    @:keep
    public dynamic function _pack(_oldMsg:go.Slice<go.GoUInt8>, _compression:go.GoMap<go.GoString, go.GoInt>, _compressionOff:go.GoInt):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.GoInt; var _2 : go.Error; } return @:_0 __self__.value._pack(_oldMsg, _compression, _compressionOff);
    @:keep
    public dynamic function goString():go.GoString return @:_0 __self__.value.goString();
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : _internal.golangdotorg.x.net.dns.dnsmessage.Dnsmessage_resourceheaderpointer.ResourceHeaderPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
