package go._internal.crypto.x509.pkix;
import go._internal.encoding.asn1.Asn1;
import go._internal.encoding.hex.Hex;
import go._internal.fmt.Fmt;
@:structInit @:using(go._internal.crypto.x509.pkix.Pkix_tbscertificatelist_static_extension.TBSCertificateList_static_extension) @:using(go._internal.crypto.x509.pkix.Pkix_tbscertificatelist_static_extension.TBSCertificateList_static_extension) class TBSCertificateList {
    public var raw : go._internal.encoding.asn1.Asn1_rawcontent.RawContent = (new go._internal.encoding.asn1.Asn1_rawcontent.RawContent(0, 0) : go._internal.encoding.asn1.Asn1_rawcontent.RawContent);
    @:tag("`asn1:\"optional,default:0\"`")
    public var version : go.GoInt = 0;
    public var signature : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier = ({} : go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier);
    public var issuer : go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence = (new go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence(0, 0) : go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence);
    public var thisUpdate : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    @:tag("`asn1:\"optional\"`")
    public var nextUpdate : go._internal.time.Time_time.Time = ({} : go._internal.time.Time_time.Time);
    @:tag("`asn1:\"optional\"`")
    public var revokedCertificates : go.Slice<go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate> = (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate>);
    @:tag("`asn1:\"tag:0,optional,explicit\"`")
    public var extensions : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension> = (null : go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>);
    public function new(?raw:go._internal.encoding.asn1.Asn1_rawcontent.RawContent, ?version:go.GoInt, ?signature:go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier, ?issuer:go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence, ?thisUpdate:go._internal.time.Time_time.Time, ?nextUpdate:go._internal.time.Time_time.Time, ?revokedCertificates:go.Slice<go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate>, ?extensions:go.Slice<go._internal.crypto.x509.pkix.Pkix_extension.Extension>) {
        if (raw != null) this.raw = raw;
        if (version != null) this.version = version;
        if (signature != null) this.signature = signature;
        if (issuer != null) this.issuer = issuer;
        if (thisUpdate != null) this.thisUpdate = thisUpdate;
        if (nextUpdate != null) this.nextUpdate = nextUpdate;
        if (revokedCertificates != null) this.revokedCertificates = revokedCertificates;
        if (extensions != null) this.extensions = extensions;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "raw", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotencodingdotasn1dotasn1_rawcontentdotrawcontent.__type__godot_internaldotencodingdotasn1dotAsn1_rawcontentdotRawContent }, optional : false }, { name : "version", embedded : false, tag : "`asn1:\"optional,default:0\"`", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "signature", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_algorithmidentifierdotalgorithmidentifier.__type__godot_internaldotcryptodotx509dotpkixdotPkix_algorithmidentifierdotAlgorithmIdentifier }, optional : false }, { name : "issuer", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_rdnsequencedotrdnsequence.__type__godot_internaldotcryptodotx509dotpkixdotPkix_rdnsequencedotRDNSequence }, optional : false }, { name : "thisUpdate", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false }, { name : "nextUpdate", embedded : false, tag : "`asn1:\"optional\"`", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldottimedottime_timedottime.__type__godot_internaldottimedotTime_timedotTime }, optional : false }, { name : "revokedCertificates", embedded : false, tag : "`asn1:\"optional\"`", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_revokedcertificatedotrevokedcertificate.__type__godot_internaldotcryptodotx509dotpkixdotPkix_revokedcertificatedotRevokedCertificate }) }, optional : false }, { name : "extensions", embedded : false, tag : "`asn1:\"tag:0,optional,explicit\"`", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotpkixdotpkix_extensiondotextension.__type__godot_internaldotcryptodotx509dotpkixdotPkix_extensiondotExtension }) }, optional : false }])));
    public function __copy__() {
        return new TBSCertificateList(raw, version, signature, issuer, thisUpdate, nextUpdate, revokedCertificates, extensions);
    }
}
