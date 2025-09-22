package go.crypto.x509.pkix;
/**
    * AlgorithmIdentifier represents the ASN.1 structure of the same name. See RFC
    * 5280, section 4.1.1.2.
    
    
    * @see https://pkg.go.dev/crypto/x509/pkix/#AlgorithmIdentifier
**/
@:eager typedef AlgorithmIdentifier = go._internal.crypto.x509.pkix.Pkix_algorithmidentifier.AlgorithmIdentifier;
/**
    * AttributeTypeAndValue mirrors the ASN.1 structure of the same name in
    * RFC 5280, Section 4.1.2.4.
    
    
    * @see https://pkg.go.dev/crypto/x509/pkix/#AttributeTypeAndValue
**/
@:eager typedef AttributeTypeAndValue = go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue.AttributeTypeAndValue;
/**
    * AttributeTypeAndValueSET represents a set of ASN.1 sequences of
    * AttributeTypeAndValue sequences from RFC 2986 (PKCS #10).
    
    
    * @see https://pkg.go.dev/crypto/x509/pkix/#AttributeTypeAndValueSET
**/
@:eager typedef AttributeTypeAndValueSET = go._internal.crypto.x509.pkix.Pkix_attributetypeandvalueset.AttributeTypeAndValueSET;
/**
    * Extension represents the ASN.1 structure of the same name. See RFC
    * 5280, section 4.2.
    
    
    * @see https://pkg.go.dev/crypto/x509/pkix/#Extension
**/
@:eager typedef Extension = go._internal.crypto.x509.pkix.Pkix_extension.Extension;
/**
    * Name represents an X.509 distinguished name. This only includes the common
    * elements of a DN. Note that Name is only an approximation of the X.509
    * structure. If an accurate representation is needed, asn1.Unmarshal the raw
    * subject or issuer as an RDNSequence.
    
    
    * @see https://pkg.go.dev/crypto/x509/pkix/#Name
**/
@:eager typedef Name = go._internal.crypto.x509.pkix.Pkix_name.Name;
/**
    * CertificateList represents the ASN.1 structure of the same name. See RFC
    * 5280, section 5.1. Use Certificate.CheckCRLSignature to verify the
    * signature.
    * 
    * Deprecated: x509.RevocationList should be used instead.
    
    
    * @see https://pkg.go.dev/crypto/x509/pkix/#CertificateList
**/
@:eager typedef CertificateList = go._internal.crypto.x509.pkix.Pkix_certificatelist.CertificateList;
/**
    * TBSCertificateList represents the ASN.1 structure of the same name. See RFC
    * 5280, section 5.1.
    * 
    * Deprecated: x509.RevocationList should be used instead.
    
    
    * @see https://pkg.go.dev/crypto/x509/pkix/#TBSCertificateList
**/
@:eager typedef TBSCertificateList = go._internal.crypto.x509.pkix.Pkix_tbscertificatelist.TBSCertificateList;
/**
    * RevokedCertificate represents the ASN.1 structure of the same name. See RFC
    * 5280, section 5.1.
    
    
    * @see https://pkg.go.dev/crypto/x509/pkix/#RevokedCertificate
**/
@:eager typedef RevokedCertificate = go._internal.crypto.x509.pkix.Pkix_revokedcertificate.RevokedCertificate;
/**
    
    * @see https://pkg.go.dev/crypto/x509/pkix/#RDNSequence
**/
@:eager typedef RDNSequence = go._internal.crypto.x509.pkix.Pkix_rdnsequence.RDNSequence;
/**
    
    * @see https://pkg.go.dev/crypto/x509/pkix/#RelativeDistinguishedNameSET
**/
@:eager typedef RelativeDistinguishedNameSET = go._internal.crypto.x509.pkix.Pkix_relativedistinguishednameset.RelativeDistinguishedNameSET;
@:eager typedef AlgorithmIdentifier_asInterface = go._internal.crypto.x509.pkix.Pkix_algorithmidentifier_asinterface.AlgorithmIdentifier_asInterface;
@:eager typedef AlgorithmIdentifierPointer = go._internal.crypto.x509.pkix.Pkix_algorithmidentifierpointer.AlgorithmIdentifierPointer;
@:eager typedef AttributeTypeAndValue_asInterface = go._internal.crypto.x509.pkix.Pkix_attributetypeandvalue_asinterface.AttributeTypeAndValue_asInterface;
@:eager typedef AttributeTypeAndValuePointer = go._internal.crypto.x509.pkix.Pkix_attributetypeandvaluepointer.AttributeTypeAndValuePointer;
@:eager typedef AttributeTypeAndValueSET_asInterface = go._internal.crypto.x509.pkix.Pkix_attributetypeandvalueset_asinterface.AttributeTypeAndValueSET_asInterface;
@:eager typedef AttributeTypeAndValueSETPointer = go._internal.crypto.x509.pkix.Pkix_attributetypeandvaluesetpointer.AttributeTypeAndValueSETPointer;
@:eager typedef Extension_asInterface = go._internal.crypto.x509.pkix.Pkix_extension_asinterface.Extension_asInterface;
@:eager typedef ExtensionPointer = go._internal.crypto.x509.pkix.Pkix_extensionpointer.ExtensionPointer;
@:eager typedef Name_asInterface = go._internal.crypto.x509.pkix.Pkix_name_asinterface.Name_asInterface;
@:eager typedef NamePointer = go._internal.crypto.x509.pkix.Pkix_namepointer.NamePointer;
@:eager typedef CertificateList_asInterface = go._internal.crypto.x509.pkix.Pkix_certificatelist_asinterface.CertificateList_asInterface;
@:eager typedef CertificateListPointer = go._internal.crypto.x509.pkix.Pkix_certificatelistpointer.CertificateListPointer;
@:eager typedef TBSCertificateList_asInterface = go._internal.crypto.x509.pkix.Pkix_tbscertificatelist_asinterface.TBSCertificateList_asInterface;
@:eager typedef TBSCertificateListPointer = go._internal.crypto.x509.pkix.Pkix_tbscertificatelistpointer.TBSCertificateListPointer;
@:eager typedef RevokedCertificate_asInterface = go._internal.crypto.x509.pkix.Pkix_revokedcertificate_asinterface.RevokedCertificate_asInterface;
@:eager typedef RevokedCertificatePointer = go._internal.crypto.x509.pkix.Pkix_revokedcertificatepointer.RevokedCertificatePointer;
@:eager typedef RDNSequence_asInterface = go._internal.crypto.x509.pkix.Pkix_rdnsequence_asinterface.RDNSequence_asInterface;
@:eager typedef RDNSequencePointer = go._internal.crypto.x509.pkix.Pkix_rdnsequencepointer.RDNSequencePointer;
@:eager typedef RelativeDistinguishedNameSET_asInterface = go._internal.crypto.x509.pkix.Pkix_relativedistinguishednameset_asinterface.RelativeDistinguishedNameSET_asInterface;
@:eager typedef RelativeDistinguishedNameSETPointer = go._internal.crypto.x509.pkix.Pkix_relativedistinguishednamesetpointer.RelativeDistinguishedNameSETPointer;
@:eager typedef AlgorithmIdentifierPointer_asInterface = go._internal.crypto.x509.pkix.Pkix_algorithmidentifierpointer_asinterface.AlgorithmIdentifierPointer_asInterface;
@:eager typedef AlgorithmIdentifierPointerPointer = go._internal.crypto.x509.pkix.Pkix_algorithmidentifierpointerpointer.AlgorithmIdentifierPointerPointer;
@:eager typedef AttributeTypeAndValuePointer_asInterface = go._internal.crypto.x509.pkix.Pkix_attributetypeandvaluepointer_asinterface.AttributeTypeAndValuePointer_asInterface;
@:eager typedef AttributeTypeAndValuePointerPointer = go._internal.crypto.x509.pkix.Pkix_attributetypeandvaluepointerpointer.AttributeTypeAndValuePointerPointer;
@:eager typedef AttributeTypeAndValueSETPointer_asInterface = go._internal.crypto.x509.pkix.Pkix_attributetypeandvaluesetpointer_asinterface.AttributeTypeAndValueSETPointer_asInterface;
@:eager typedef AttributeTypeAndValueSETPointerPointer = go._internal.crypto.x509.pkix.Pkix_attributetypeandvaluesetpointerpointer.AttributeTypeAndValueSETPointerPointer;
@:eager typedef ExtensionPointer_asInterface = go._internal.crypto.x509.pkix.Pkix_extensionpointer_asinterface.ExtensionPointer_asInterface;
@:eager typedef ExtensionPointerPointer = go._internal.crypto.x509.pkix.Pkix_extensionpointerpointer.ExtensionPointerPointer;
@:eager typedef NamePointer_asInterface = go._internal.crypto.x509.pkix.Pkix_namepointer_asinterface.NamePointer_asInterface;
@:eager typedef NamePointerPointer = go._internal.crypto.x509.pkix.Pkix_namepointerpointer.NamePointerPointer;
@:eager typedef CertificateListPointer_asInterface = go._internal.crypto.x509.pkix.Pkix_certificatelistpointer_asinterface.CertificateListPointer_asInterface;
@:eager typedef CertificateListPointerPointer = go._internal.crypto.x509.pkix.Pkix_certificatelistpointerpointer.CertificateListPointerPointer;
@:eager typedef TBSCertificateListPointer_asInterface = go._internal.crypto.x509.pkix.Pkix_tbscertificatelistpointer_asinterface.TBSCertificateListPointer_asInterface;
@:eager typedef TBSCertificateListPointerPointer = go._internal.crypto.x509.pkix.Pkix_tbscertificatelistpointerpointer.TBSCertificateListPointerPointer;
@:eager typedef RevokedCertificatePointer_asInterface = go._internal.crypto.x509.pkix.Pkix_revokedcertificatepointer_asinterface.RevokedCertificatePointer_asInterface;
@:eager typedef RevokedCertificatePointerPointer = go._internal.crypto.x509.pkix.Pkix_revokedcertificatepointerpointer.RevokedCertificatePointerPointer;
@:eager typedef RDNSequencePointer_asInterface = go._internal.crypto.x509.pkix.Pkix_rdnsequencepointer_asinterface.RDNSequencePointer_asInterface;
@:eager typedef RDNSequencePointerPointer = go._internal.crypto.x509.pkix.Pkix_rdnsequencepointerpointer.RDNSequencePointerPointer;
@:eager typedef RelativeDistinguishedNameSETPointer_asInterface = go._internal.crypto.x509.pkix.Pkix_relativedistinguishednamesetpointer_asinterface.RelativeDistinguishedNameSETPointer_asInterface;
@:eager typedef RelativeDistinguishedNameSETPointerPointer = go._internal.crypto.x509.pkix.Pkix_relativedistinguishednamesetpointerpointer.RelativeDistinguishedNameSETPointerPointer;
/**
    * Package pkix contains shared, low level structures used for ASN.1 parsing
    * and serialization of X.509 certificates, CRL and OCSP.
**/
class Pkix {

}
