package go._internal.crypto.x509.pkix;
import go._internal.encoding.asn1.Asn1;
import go._internal.encoding.hex.Hex;
import go._internal.fmt.Fmt;
class Name_asInterface {
    @:keep
    public dynamic function string():go.GoString return @:_0 __self__.value.string();
    @:keep
    public dynamic function toRDNSequence():go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence return @:_0 __self__.value.toRDNSequence();
    @:keep
    public dynamic function _appendRDNs(_in:go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence, _values:go.Slice<go.GoString>, _oid:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier):go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence return @:_0 __self__.value._appendRDNs(_in, _values, _oid);
    @:keep
    public dynamic function fillFromRDNSequence(_rdns:go.Ref<go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence>):Void @:_0 __self__.value.fillFromRDNSequence(_rdns);
    public function new(__self__, __type__) {
        this.__self__ = __self__;
        this.__type__ = __type__;
    }
    public function __underlying__() return new go.AnyInterface((__type__.kind() == go._internal.internal.reflect.Reflect.KindType.pointer && !go._internal.internal.reflect.Reflect.isReflectTypeRef(__type__)) ? (__self__ : Dynamic) : (__self__.value : Dynamic), __type__);
    var __self__ : go._internal.crypto.x509.pkix.Pkix_namepointer.NamePointer;
    var __type__ : go._internal.internal.reflect.Reflect._Type;
}
