package go._internal.crypto.x509.pkix;
import go._internal.encoding.asn1.Asn1;
import go._internal.encoding.hex.Hex;
import go._internal.fmt.Fmt;
@:keep @:allow(go._internal.crypto.x509.pkix.Pkix.CertificateList_asInterface) class CertificateList_static_extension {
    @:keep
    @:tdfield
    static public function hasExpired( _certList:go.Ref<go._internal.crypto.x509.pkix.Pkix_certificatelist.CertificateList>, _now:go._internal.time.Time_time.Time):Bool {
        @:recv var _certList:go.Ref<go._internal.crypto.x509.pkix.Pkix_certificatelist.CertificateList> = _certList;
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L296"
        return !_now.before((@:checkr _certList ?? throw "null pointer dereference").tBSCertList.nextUpdate?.__copy__());
    }
}
