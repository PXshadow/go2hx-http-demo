package go._internal.crypto.x509.pkix;
import go._internal.encoding.asn1.Asn1;
import go._internal.encoding.hex.Hex;
import go._internal.fmt.Fmt;
function _oidInAttributeTypeAndValue(_oid:go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier, _atv:go.Slice<go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue>):Bool {
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L275"
        if (_atv != null) for (__0 => _a in _atv) {
            //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L276"
            if (_a.type.equal(_oid)) {
                //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L277"
                return true;
            };
        };
        //"file:///C:/Users/conta/.go/go1.21.3/src/crypto/x509/pkix/pkix.go#L280"
        return false;
    }
