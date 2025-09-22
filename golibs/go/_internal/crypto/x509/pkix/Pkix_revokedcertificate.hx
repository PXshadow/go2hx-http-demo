package go._internal.crypto.x509.pkix;
import go._internal.encoding.asn1.Asn1;
import go._internal.encoding.hex.Hex;
import go._internal.fmt.Fmt;
@:structInit @:using(go._internal.crypto.x509.pkix.Pkix_revokedcertificate_static_extension.RevokedCertificate_static_extension) @:using(go._internal.crypto.x509.pkix.Pkix_revokedcertificate_static_extension.RevokedCertificate_static_extension) class RevokedCertificate {
    public var serialNumber : go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
    public var revocationTime : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    @:tag("`asn1:\"optional\"`")
    public var extensions : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension> = (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
    public function new(?serialNumber:go.Ref<go._internal.math.big.Big_int_.Int_>, ?revocationTime:go._internal.time.Time_time.Time, ?extensions:go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>) {
        if (serialNumber != null) this.serialNumber = serialNumber;
        if (revocationTime != null) this.revocationTime = revocationTime;
        if (extensions != null) this.extensions = extensions;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "serialNumber", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }) }, optional : false }, { name : "revocationTime", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false }, { name : "extensions", embedded : false, tag : "`asn1:\"optional\"`", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_extensiondotextension.__type__godot_internaldotcryptodotx509dotpkixdotPkix_extensiondotExtension }) }, optional : false }])));
    public function __copy__() {
        return new RevokedCertificate(serialNumber, revocationTime, extensions);
    }
}
