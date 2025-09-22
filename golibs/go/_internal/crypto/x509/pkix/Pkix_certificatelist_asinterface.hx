package go._internal.crypto.x509.pkix;
import go._internal.encoding.asn1.Asn1;
import go._internal.encoding.hex.Hex;
import go._internal.fmt.Fmt;
class CertificateList_asInterface {
    @:keep
    public dynamic function hasExpired(_now:go._internal.time.Time_time.Time):Bool return @:_0 __self__.value.hasExpired(_now);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.x509.pkix.Pkix_certificatelistpointer.CertificateListPointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
