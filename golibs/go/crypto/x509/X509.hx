package go.crypto.x509;
/**
    * Possible values for the EncryptPEMBlock encryption algorithm.
    
    
**/
var pEMCipherDES : PEMCipher = 1i64;
/**
    * Possible values for the EncryptPEMBlock encryption algorithm.
    
    
**/
var pEMCipher3DES : PEMCipher = 2i64;
/**
    * Possible values for the EncryptPEMBlock encryption algorithm.
    
    
**/
var pEMCipherAES128 : PEMCipher = 3i64;
/**
    * Possible values for the EncryptPEMBlock encryption algorithm.
    
    
**/
var pEMCipherAES192 : PEMCipher = 4i64;
/**
    * Possible values for the EncryptPEMBlock encryption algorithm.
    
    
**/
var pEMCipherAES256 : PEMCipher = 5i64;
/**
    * NotAuthorizedToSign results when a certificate is signed by another
    * which isn't marked as a CA certificate.
    
    
**/
var notAuthorizedToSign : InvalidReason = 0i64;
/**
    * Expired results when a certificate has expired, based on the time
    * given in the VerifyOptions.
    
    
**/
var expired : InvalidReason = 1i64;
/**
    * CANotAuthorizedForThisName results when an intermediate or root
    * certificate has a name constraint which doesn't permit a DNS or
    * other name (including IP address) in the leaf certificate.
    
    
**/
var cANotAuthorizedForThisName : InvalidReason = 2i64;
/**
    * TooManyIntermediates results when a path length constraint is
    * violated.
    
    
**/
var tooManyIntermediates : InvalidReason = 3i64;
/**
    * IncompatibleUsage results when the certificate's key usage indicates
    * that it may only be used for a different purpose.
    
    
**/
var incompatibleUsage : InvalidReason = 4i64;
/**
    * NameMismatch results when the subject name of a parent certificate
    * does not match the issuer name in the child.
    
    
**/
var nameMismatch : InvalidReason = 5i64;
/**
    * NameConstraintsWithoutSANs is a legacy error and is no longer returned.
    
    
**/
var nameConstraintsWithoutSANs : InvalidReason = 6i64;
/**
    * UnconstrainedName results when a CA certificate contains permitted
    * name constraints, but leaf certificate contains a name of an
    * unsupported or unconstrained type.
    
    
**/
var unconstrainedName : InvalidReason = 7i64;
/**
    * TooManyConstraints results when the number of comparison operations
    * needed to check a certificate exceeds the limit set by
    * VerifyOptions.MaxConstraintComparisions. This limit exists to
    * prevent pathological certificates can consuming excessive amounts of
    * CPU time to verify.
    
    
**/
var tooManyConstraints : InvalidReason = 8i64;
/**
    * CANotAuthorizedForExtKeyUsage results when an intermediate or root
    * certificate does not permit a requested extended key usage.
    
    
**/
var cANotAuthorizedForExtKeyUsage : InvalidReason = 9i64;
/**
    
    
    
**/
var unknownSignatureAlgorithm : SignatureAlgorithm = 0i64;
/**
    
    
    * Unsupported.
**/
var mD2WithRSA : SignatureAlgorithm = 1i64;
/**
    
    
    * Only supported for signing, not verification.
**/
var mD5WithRSA : SignatureAlgorithm = 2i64;
/**
    
    
    * Only supported for signing, and verification of CRLs, CSRs, and OCSP responses.
**/
var sHA1WithRSA : SignatureAlgorithm = 3i64;
/**
    
    
    
**/
var sHA256WithRSA : SignatureAlgorithm = 4i64;
/**
    
    
    
**/
var sHA384WithRSA : SignatureAlgorithm = 5i64;
/**
    
    
    
**/
var sHA512WithRSA : SignatureAlgorithm = 6i64;
/**
    
    
    * Unsupported.
**/
var dSAWithSHA1 : SignatureAlgorithm = 7i64;
/**
    
    
    * Unsupported.
**/
var dSAWithSHA256 : SignatureAlgorithm = 8i64;
/**
    
    
    * Only supported for signing, and verification of CRLs, CSRs, and OCSP responses.
**/
var eCDSAWithSHA1 : SignatureAlgorithm = 9i64;
/**
    
    
    
**/
var eCDSAWithSHA256 : SignatureAlgorithm = 10i64;
/**
    
    
    
**/
var eCDSAWithSHA384 : SignatureAlgorithm = 11i64;
/**
    
    
    
**/
var eCDSAWithSHA512 : SignatureAlgorithm = 12i64;
/**
    
    
    
**/
var sHA256WithRSAPSS : SignatureAlgorithm = 13i64;
/**
    
    
    
**/
var sHA384WithRSAPSS : SignatureAlgorithm = 14i64;
/**
    
    
    
**/
var sHA512WithRSAPSS : SignatureAlgorithm = 15i64;
/**
    
    
    
**/
var pureEd25519 : SignatureAlgorithm = 16i64;
/**
    
    
    
**/
var unknownPublicKeyAlgorithm : PublicKeyAlgorithm = 0i64;
/**
    
    
    
**/
var rSA : PublicKeyAlgorithm = 1i64;
/**
    
    
    * Only supported for parsing.
**/
var dSA : PublicKeyAlgorithm = 2i64;
/**
    
    
    
**/
var eCDSA : PublicKeyAlgorithm = 3i64;
/**
    
    
    
**/
var ed25519 : PublicKeyAlgorithm = 4i64;
/**
    
    
    
**/
var keyUsageDigitalSignature : KeyUsage = 1i64;
/**
    
    
    
**/
var keyUsageContentCommitment : KeyUsage = 2i64;
/**
    
    
    
**/
var keyUsageKeyEncipherment : KeyUsage = 4i64;
/**
    
    
    
**/
var keyUsageDataEncipherment : KeyUsage = 8i64;
/**
    
    
    
**/
var keyUsageKeyAgreement : KeyUsage = 16i64;
/**
    
    
    
**/
var keyUsageCertSign : KeyUsage = 32i64;
/**
    
    
    
**/
var keyUsageCRLSign : KeyUsage = 64i64;
/**
    
    
    
**/
var keyUsageEncipherOnly : KeyUsage = 128i64;
/**
    
    
    
**/
var keyUsageDecipherOnly : KeyUsage = 256i64;
/**
    
    
    
**/
var extKeyUsageAny : ExtKeyUsage = 0i64;
/**
    
    
    
**/
var extKeyUsageServerAuth : ExtKeyUsage = 1i64;
/**
    
    
    
**/
var extKeyUsageClientAuth : ExtKeyUsage = 2i64;
/**
    
    
    
**/
var extKeyUsageCodeSigning : ExtKeyUsage = 3i64;
/**
    
    
    
**/
var extKeyUsageEmailProtection : ExtKeyUsage = 4i64;
/**
    
    
    
**/
var extKeyUsageIPSECEndSystem : ExtKeyUsage = 5i64;
/**
    
    
    
**/
var extKeyUsageIPSECTunnel : ExtKeyUsage = 6i64;
/**
    
    
    
**/
var extKeyUsageIPSECUser : ExtKeyUsage = 7i64;
/**
    
    
    
**/
var extKeyUsageTimeStamping : ExtKeyUsage = 8i64;
/**
    
    
    
**/
var extKeyUsageOCSPSigning : ExtKeyUsage = 9i64;
/**
    
    
    
**/
var extKeyUsageMicrosoftServerGatedCrypto : ExtKeyUsage = 10i64;
/**
    
    
    
**/
var extKeyUsageNetscapeServerGatedCrypto : ExtKeyUsage = 11i64;
/**
    
    
    
**/
var extKeyUsageMicrosoftCommercialCodeSigning : ExtKeyUsage = 12i64;
/**
    
    
    
**/
var extKeyUsageMicrosoftKernelCodeSigning : ExtKeyUsage = 13i64;
/**
    * IncorrectPasswordError is returned when an incorrect password is detected.
    
    
**/
var incorrectPasswordError(get, set) : go.Error;
private function get_incorrectPasswordError():go.Error return go._internal.crypto.x509.X509_incorrectpassworderror.incorrectPasswordError;
private function set_incorrectPasswordError(v:go.Error):go.Error {
    go._internal.crypto.x509.X509_incorrectpassworderror.incorrectPasswordError = v;
    return v;
}
/**
    * ErrUnsupportedAlgorithm results from attempting to perform an operation that
    * involves algorithms that are not currently implemented.
    
    
**/
var errUnsupportedAlgorithm(get, set) : go.Error;
private function get_errUnsupportedAlgorithm():go.Error return go._internal.crypto.x509.X509_errunsupportedalgorithm.errUnsupportedAlgorithm;
private function set_errUnsupportedAlgorithm(v:go.Error):go.Error {
    go._internal.crypto.x509.X509_errunsupportedalgorithm.errUnsupportedAlgorithm = v;
    return v;
}
/**
    * CertPool is a set of certificates.
    
    
    * @see https://pkg.go.dev/crypto/x509/#CertPool
**/
@:eager typedef CertPool = go._internal.crypto.x509.X509_certpool.CertPool;
/**
    * CertificateInvalidError results when an odd error occurs. Users of this
    * library probably want to handle all these errors uniformly.
    
    
    * @see https://pkg.go.dev/crypto/x509/#CertificateInvalidError
**/
@:eager typedef CertificateInvalidError = go._internal.crypto.x509.X509_certificateinvaliderror.CertificateInvalidError;
/**
    * HostnameError results when the set of authorized names doesn't match the
    * requested name.
    
    
    * @see https://pkg.go.dev/crypto/x509/#HostnameError
**/
@:eager typedef HostnameError = go._internal.crypto.x509.X509_hostnameerror.HostnameError;
/**
    * UnknownAuthorityError results when the certificate issuer is unknown
    
    
    * @see https://pkg.go.dev/crypto/x509/#UnknownAuthorityError
**/
@:eager typedef UnknownAuthorityError = go._internal.crypto.x509.X509_unknownauthorityerror.UnknownAuthorityError;
/**
    * SystemRootsError results when we fail to load the system root certificates.
    
    
    * @see https://pkg.go.dev/crypto/x509/#SystemRootsError
**/
@:eager typedef SystemRootsError = go._internal.crypto.x509.X509_systemrootserror.SystemRootsError;
/**
    * VerifyOptions contains parameters for Certificate.Verify.
    
    
    * @see https://pkg.go.dev/crypto/x509/#VerifyOptions
**/
@:eager typedef VerifyOptions = go._internal.crypto.x509.X509_verifyoptions.VerifyOptions;
/**
    * A Certificate represents an X.509 certificate.
    
    
    * @see https://pkg.go.dev/crypto/x509/#Certificate
**/
@:eager typedef Certificate = go._internal.crypto.x509.X509_certificate.Certificate;
/**
    * ConstraintViolationError results when a requested usage is not permitted by
    * a certificate. For example: checking a signature when the public key isn't a
    * certificate signing key.
    
    
    * @see https://pkg.go.dev/crypto/x509/#ConstraintViolationError
**/
@:eager typedef ConstraintViolationError = go._internal.crypto.x509.X509_constraintviolationerror.ConstraintViolationError;
/**
    
    
    
    * @see https://pkg.go.dev/crypto/x509/#UnhandledCriticalExtension
**/
@:eager typedef UnhandledCriticalExtension = go._internal.crypto.x509.X509_unhandledcriticalextension.UnhandledCriticalExtension;
/**
    * CertificateRequest represents a PKCS #10, certificate signature request.
    
    
    * @see https://pkg.go.dev/crypto/x509/#CertificateRequest
**/
@:eager typedef CertificateRequest = go._internal.crypto.x509.X509_certificaterequest.CertificateRequest;
/**
    * RevocationListEntry represents an entry in the revokedCertificates
    * sequence of a CRL.
    
    
    * @see https://pkg.go.dev/crypto/x509/#RevocationListEntry
**/
@:eager typedef RevocationListEntry = go._internal.crypto.x509.X509_revocationlistentry.RevocationListEntry;
/**
    * RevocationList represents a Certificate Revocation List (CRL) as specified
    * by RFC 5280.
    
    
    * @see https://pkg.go.dev/crypto/x509/#RevocationList
**/
@:eager typedef RevocationList = go._internal.crypto.x509.X509_revocationlist.RevocationList;
/**
    
    * @see https://pkg.go.dev/crypto/x509/#PEMCipher
**/
@:eager typedef PEMCipher = go._internal.crypto.x509.X509_pemcipher.PEMCipher;
/**
    
    * @see https://pkg.go.dev/crypto/x509/#InvalidReason
**/
@:eager typedef InvalidReason = go._internal.crypto.x509.X509_invalidreason.InvalidReason;
/**
    
    * @see https://pkg.go.dev/crypto/x509/#SignatureAlgorithm
**/
@:eager typedef SignatureAlgorithm = go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm;
/**
    
    * @see https://pkg.go.dev/crypto/x509/#PublicKeyAlgorithm
**/
@:eager typedef PublicKeyAlgorithm = go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm;
/**
    * KeyUsage represents the set of actions that are valid for a given key. It's
    * a bitmap of the KeyUsage* constants.
    * @see https://pkg.go.dev/crypto/x509/#KeyUsage
**/
@:eager typedef KeyUsage = go._internal.crypto.x509.X509_keyusage.KeyUsage;
/**
    * ExtKeyUsage represents an extended set of actions that are valid for a given key.
    * Each of the ExtKeyUsage* constants define a unique action.
    * @see https://pkg.go.dev/crypto/x509/#ExtKeyUsage
**/
@:eager typedef ExtKeyUsage = go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage;
/**
    * An InsecureAlgorithmError indicates that the SignatureAlgorithm used to
    * generate the signature is not secure, and the signature has been rejected.
    * 
    * To temporarily restore support for SHA-1 signatures, include the value
    * "x509sha1=1" in the GODEBUG environment variable. Note that this option will
    * be removed in a future release.
    * @see https://pkg.go.dev/crypto/x509/#InsecureAlgorithmError
**/
@:eager typedef InsecureAlgorithmError = go._internal.crypto.x509.X509_insecurealgorithmerror.InsecureAlgorithmError;
@:eager typedef CertPool_asInterface = go._internal.crypto.x509.X509_certpool_asinterface.CertPool_asInterface;
@:eager typedef CertPoolPointer = go._internal.crypto.x509.X509_certpoolpointer.CertPoolPointer;
@:eager typedef CertificateInvalidError_asInterface = go._internal.crypto.x509.X509_certificateinvaliderror_asinterface.CertificateInvalidError_asInterface;
@:eager typedef CertificateInvalidErrorPointer = go._internal.crypto.x509.X509_certificateinvaliderrorpointer.CertificateInvalidErrorPointer;
@:eager typedef HostnameError_asInterface = go._internal.crypto.x509.X509_hostnameerror_asinterface.HostnameError_asInterface;
@:eager typedef HostnameErrorPointer = go._internal.crypto.x509.X509_hostnameerrorpointer.HostnameErrorPointer;
@:eager typedef UnknownAuthorityError_asInterface = go._internal.crypto.x509.X509_unknownauthorityerror_asinterface.UnknownAuthorityError_asInterface;
@:eager typedef UnknownAuthorityErrorPointer = go._internal.crypto.x509.X509_unknownauthorityerrorpointer.UnknownAuthorityErrorPointer;
@:eager typedef SystemRootsError_asInterface = go._internal.crypto.x509.X509_systemrootserror_asinterface.SystemRootsError_asInterface;
@:eager typedef SystemRootsErrorPointer = go._internal.crypto.x509.X509_systemrootserrorpointer.SystemRootsErrorPointer;
@:eager typedef VerifyOptions_asInterface = go._internal.crypto.x509.X509_verifyoptions_asinterface.VerifyOptions_asInterface;
@:eager typedef VerifyOptionsPointer = go._internal.crypto.x509.X509_verifyoptionspointer.VerifyOptionsPointer;
@:eager typedef Certificate_asInterface = go._internal.crypto.x509.X509_certificate_asinterface.Certificate_asInterface;
@:eager typedef CertificatePointer = go._internal.crypto.x509.X509_certificatepointer.CertificatePointer;
@:eager typedef ConstraintViolationError_asInterface = go._internal.crypto.x509.X509_constraintviolationerror_asinterface.ConstraintViolationError_asInterface;
@:eager typedef ConstraintViolationErrorPointer = go._internal.crypto.x509.X509_constraintviolationerrorpointer.ConstraintViolationErrorPointer;
@:eager typedef UnhandledCriticalExtension_asInterface = go._internal.crypto.x509.X509_unhandledcriticalextension_asinterface.UnhandledCriticalExtension_asInterface;
@:eager typedef UnhandledCriticalExtensionPointer = go._internal.crypto.x509.X509_unhandledcriticalextensionpointer.UnhandledCriticalExtensionPointer;
@:eager typedef CertificateRequest_asInterface = go._internal.crypto.x509.X509_certificaterequest_asinterface.CertificateRequest_asInterface;
@:eager typedef CertificateRequestPointer = go._internal.crypto.x509.X509_certificaterequestpointer.CertificateRequestPointer;
@:eager typedef RevocationListEntry_asInterface = go._internal.crypto.x509.X509_revocationlistentry_asinterface.RevocationListEntry_asInterface;
@:eager typedef RevocationListEntryPointer = go._internal.crypto.x509.X509_revocationlistentrypointer.RevocationListEntryPointer;
@:eager typedef RevocationList_asInterface = go._internal.crypto.x509.X509_revocationlist_asinterface.RevocationList_asInterface;
@:eager typedef RevocationListPointer = go._internal.crypto.x509.X509_revocationlistpointer.RevocationListPointer;
@:eager typedef PEMCipher_asInterface = go._internal.crypto.x509.X509_pemcipher_asinterface.PEMCipher_asInterface;
@:eager typedef PEMCipherPointer = go._internal.crypto.x509.X509_pemcipherpointer.PEMCipherPointer;
@:eager typedef InvalidReason_asInterface = go._internal.crypto.x509.X509_invalidreason_asinterface.InvalidReason_asInterface;
@:eager typedef InvalidReasonPointer = go._internal.crypto.x509.X509_invalidreasonpointer.InvalidReasonPointer;
@:eager typedef SignatureAlgorithm_asInterface = go._internal.crypto.x509.X509_signaturealgorithm_asinterface.SignatureAlgorithm_asInterface;
@:eager typedef SignatureAlgorithmPointer = go._internal.crypto.x509.X509_signaturealgorithmpointer.SignatureAlgorithmPointer;
@:eager typedef PublicKeyAlgorithm_asInterface = go._internal.crypto.x509.X509_publickeyalgorithm_asinterface.PublicKeyAlgorithm_asInterface;
@:eager typedef PublicKeyAlgorithmPointer = go._internal.crypto.x509.X509_publickeyalgorithmpointer.PublicKeyAlgorithmPointer;
@:eager typedef KeyUsage_asInterface = go._internal.crypto.x509.X509_keyusage_asinterface.KeyUsage_asInterface;
@:eager typedef KeyUsagePointer = go._internal.crypto.x509.X509_keyusagepointer.KeyUsagePointer;
@:eager typedef ExtKeyUsage_asInterface = go._internal.crypto.x509.X509_extkeyusage_asinterface.ExtKeyUsage_asInterface;
@:eager typedef ExtKeyUsagePointer = go._internal.crypto.x509.X509_extkeyusagepointer.ExtKeyUsagePointer;
@:eager typedef InsecureAlgorithmError_asInterface = go._internal.crypto.x509.X509_insecurealgorithmerror_asinterface.InsecureAlgorithmError_asInterface;
@:eager typedef InsecureAlgorithmErrorPointer = go._internal.crypto.x509.X509_insecurealgorithmerrorpointer.InsecureAlgorithmErrorPointer;
@:eager typedef CertPoolPointer_asInterface = go._internal.crypto.x509.X509_certpoolpointer_asinterface.CertPoolPointer_asInterface;
@:eager typedef CertPoolPointerPointer = go._internal.crypto.x509.X509_certpoolpointerpointer.CertPoolPointerPointer;
@:eager typedef CertificateInvalidErrorPointer_asInterface = go._internal.crypto.x509.X509_certificateinvaliderrorpointer_asinterface.CertificateInvalidErrorPointer_asInterface;
@:eager typedef CertificateInvalidErrorPointerPointer = go._internal.crypto.x509.X509_certificateinvaliderrorpointerpointer.CertificateInvalidErrorPointerPointer;
@:eager typedef HostnameErrorPointer_asInterface = go._internal.crypto.x509.X509_hostnameerrorpointer_asinterface.HostnameErrorPointer_asInterface;
@:eager typedef HostnameErrorPointerPointer = go._internal.crypto.x509.X509_hostnameerrorpointerpointer.HostnameErrorPointerPointer;
@:eager typedef UnknownAuthorityErrorPointer_asInterface = go._internal.crypto.x509.X509_unknownauthorityerrorpointer_asinterface.UnknownAuthorityErrorPointer_asInterface;
@:eager typedef UnknownAuthorityErrorPointerPointer = go._internal.crypto.x509.X509_unknownauthorityerrorpointerpointer.UnknownAuthorityErrorPointerPointer;
@:eager typedef SystemRootsErrorPointer_asInterface = go._internal.crypto.x509.X509_systemrootserrorpointer_asinterface.SystemRootsErrorPointer_asInterface;
@:eager typedef SystemRootsErrorPointerPointer = go._internal.crypto.x509.X509_systemrootserrorpointerpointer.SystemRootsErrorPointerPointer;
@:eager typedef VerifyOptionsPointer_asInterface = go._internal.crypto.x509.X509_verifyoptionspointer_asinterface.VerifyOptionsPointer_asInterface;
@:eager typedef VerifyOptionsPointerPointer = go._internal.crypto.x509.X509_verifyoptionspointerpointer.VerifyOptionsPointerPointer;
@:eager typedef CertificatePointer_asInterface = go._internal.crypto.x509.X509_certificatepointer_asinterface.CertificatePointer_asInterface;
@:eager typedef CertificatePointerPointer = go._internal.crypto.x509.X509_certificatepointerpointer.CertificatePointerPointer;
@:eager typedef ConstraintViolationErrorPointer_asInterface = go._internal.crypto.x509.X509_constraintviolationerrorpointer_asinterface.ConstraintViolationErrorPointer_asInterface;
@:eager typedef ConstraintViolationErrorPointerPointer = go._internal.crypto.x509.X509_constraintviolationerrorpointerpointer.ConstraintViolationErrorPointerPointer;
@:eager typedef UnhandledCriticalExtensionPointer_asInterface = go._internal.crypto.x509.X509_unhandledcriticalextensionpointer_asinterface.UnhandledCriticalExtensionPointer_asInterface;
@:eager typedef UnhandledCriticalExtensionPointerPointer = go._internal.crypto.x509.X509_unhandledcriticalextensionpointerpointer.UnhandledCriticalExtensionPointerPointer;
@:eager typedef CertificateRequestPointer_asInterface = go._internal.crypto.x509.X509_certificaterequestpointer_asinterface.CertificateRequestPointer_asInterface;
@:eager typedef CertificateRequestPointerPointer = go._internal.crypto.x509.X509_certificaterequestpointerpointer.CertificateRequestPointerPointer;
@:eager typedef RevocationListEntryPointer_asInterface = go._internal.crypto.x509.X509_revocationlistentrypointer_asinterface.RevocationListEntryPointer_asInterface;
@:eager typedef RevocationListEntryPointerPointer = go._internal.crypto.x509.X509_revocationlistentrypointerpointer.RevocationListEntryPointerPointer;
@:eager typedef RevocationListPointer_asInterface = go._internal.crypto.x509.X509_revocationlistpointer_asinterface.RevocationListPointer_asInterface;
@:eager typedef RevocationListPointerPointer = go._internal.crypto.x509.X509_revocationlistpointerpointer.RevocationListPointerPointer;
@:eager typedef PEMCipherPointer_asInterface = go._internal.crypto.x509.X509_pemcipherpointer_asinterface.PEMCipherPointer_asInterface;
@:eager typedef PEMCipherPointerPointer = go._internal.crypto.x509.X509_pemcipherpointerpointer.PEMCipherPointerPointer;
@:eager typedef InvalidReasonPointer_asInterface = go._internal.crypto.x509.X509_invalidreasonpointer_asinterface.InvalidReasonPointer_asInterface;
@:eager typedef InvalidReasonPointerPointer = go._internal.crypto.x509.X509_invalidreasonpointerpointer.InvalidReasonPointerPointer;
@:eager typedef SignatureAlgorithmPointer_asInterface = go._internal.crypto.x509.X509_signaturealgorithmpointer_asinterface.SignatureAlgorithmPointer_asInterface;
@:eager typedef SignatureAlgorithmPointerPointer = go._internal.crypto.x509.X509_signaturealgorithmpointerpointer.SignatureAlgorithmPointerPointer;
@:eager typedef PublicKeyAlgorithmPointer_asInterface = go._internal.crypto.x509.X509_publickeyalgorithmpointer_asinterface.PublicKeyAlgorithmPointer_asInterface;
@:eager typedef PublicKeyAlgorithmPointerPointer = go._internal.crypto.x509.X509_publickeyalgorithmpointerpointer.PublicKeyAlgorithmPointerPointer;
@:eager typedef KeyUsagePointer_asInterface = go._internal.crypto.x509.X509_keyusagepointer_asinterface.KeyUsagePointer_asInterface;
@:eager typedef KeyUsagePointerPointer = go._internal.crypto.x509.X509_keyusagepointerpointer.KeyUsagePointerPointer;
@:eager typedef ExtKeyUsagePointer_asInterface = go._internal.crypto.x509.X509_extkeyusagepointer_asinterface.ExtKeyUsagePointer_asInterface;
@:eager typedef ExtKeyUsagePointerPointer = go._internal.crypto.x509.X509_extkeyusagepointerpointer.ExtKeyUsagePointerPointer;
@:eager typedef InsecureAlgorithmErrorPointer_asInterface = go._internal.crypto.x509.X509_insecurealgorithmerrorpointer_asinterface.InsecureAlgorithmErrorPointer_asInterface;
@:eager typedef InsecureAlgorithmErrorPointerPointer = go._internal.crypto.x509.X509_insecurealgorithmerrorpointerpointer.InsecureAlgorithmErrorPointerPointer;
/**
    * Package x509 implements a subset of the X.509 standard.
    * 
    * It allows parsing and generating certificates, certificate signing
    * requests, certificate revocation lists, and encoded public and private keys.
    * It provides a certificate verifier, complete with a chain builder.
    * 
    * The package targets the X.509 technical profile defined by the IETF (RFC
    * 2459/3280/5280), and as further restricted by the CA/Browser Forum Baseline
    * Requirements. There is minimal support for features outside of these
    * profiles, as the primary goal of the package is to provide compatibility
    * with the publicly trusted TLS certificate ecosystem and its policies and
    * constraints.
    * 
    * On macOS and Windows, certificate verification is handled by system APIs, but
    * the package aims to apply consistent validation rules across operating
    * systems.
**/
class X509 {
    /**
        * NewCertPool returns a new, empty CertPool.
        * @see https://pkg.go.dev/crypto/x509/#NewCertPool
    **/
    static public inline function newCertPool():go.Ref<go._internal.crypto.x509.X509_certpool.CertPool> return go._internal.crypto.x509.X509_newcertpool.newCertPool();
    /**
        * SystemCertPool returns a copy of the system cert pool.
        * 
        * On Unix systems other than macOS the environment variables SSL_CERT_FILE and
        * SSL_CERT_DIR can be used to override the system default locations for the SSL
        * certificate file and SSL certificate files directory, respectively. The
        * latter can be a colon-separated list.
        * 
        * Any mutations to the returned pool are not written to disk and do not affect
        * any other pool returned by SystemCertPool.
        * 
        * New changes in the system cert pool might not be reflected in subsequent calls.
        * @see https://pkg.go.dev/crypto/x509/#SystemCertPool
    **/
    static public inline function systemCertPool():{ var _0 : go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>; var _1 : go.Error; } return go._internal.crypto.x509.X509_systemcertpool.systemCertPool();
    /**
        * ParseCertificate parses a single certificate from the given ASN.1 DER data.
        * @see https://pkg.go.dev/crypto/x509/#ParseCertificate
    **/
    static public inline function parseCertificate(_der:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>; var _1 : go.Error; } return go._internal.crypto.x509.X509_parsecertificate.parseCertificate(_der);
    /**
        * ParseCertificates parses one or more certificates from the given ASN.1 DER
        * data. The certificates must be concatenated with no intermediate padding.
        * @see https://pkg.go.dev/crypto/x509/#ParseCertificates
    **/
    static public inline function parseCertificates(_der:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>>; var _1 : go.Error; } return go._internal.crypto.x509.X509_parsecertificates.parseCertificates(_der);
    /**
        * ParseRevocationList parses a X509 v2 Certificate Revocation List from the given
        * ASN.1 DER data.
        * @see https://pkg.go.dev/crypto/x509/#ParseRevocationList
    **/
    static public inline function parseRevocationList(_der:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.x509.X509_revocationlist.RevocationList>; var _1 : go.Error; } return go._internal.crypto.x509.X509_parserevocationlist.parseRevocationList(_der);
    /**
        * IsEncryptedPEMBlock returns whether the PEM block is password encrypted
        * according to RFC 1423.
        * 
        * Deprecated: Legacy PEM encryption as specified in RFC 1423 is insecure by
        * design. Since it does not authenticate the ciphertext, it is vulnerable to
        * padding oracle attacks that can let an attacker recover the plaintext.
        * @see https://pkg.go.dev/crypto/x509/#IsEncryptedPEMBlock
    **/
    static public inline function isEncryptedPEMBlock(_b:go.Ref<go._internal.encoding.pem.Pem_block.Block>):Bool return go._internal.crypto.x509.X509_isencryptedpemblock.isEncryptedPEMBlock(_b);
    /**
        * DecryptPEMBlock takes a PEM block encrypted according to RFC 1423 and the
        * password used to encrypt it and returns a slice of decrypted DER encoded
        * bytes. It inspects the DEK-Info header to determine the algorithm used for
        * decryption. If no DEK-Info header is present, an error is returned. If an
        * incorrect password is detected an IncorrectPasswordError is returned. Because
        * of deficiencies in the format, it's not always possible to detect an
        * incorrect password. In these cases no error will be returned but the
        * decrypted DER bytes will be random noise.
        * 
        * Deprecated: Legacy PEM encryption as specified in RFC 1423 is insecure by
        * design. Since it does not authenticate the ciphertext, it is vulnerable to
        * padding oracle attacks that can let an attacker recover the plaintext.
        * @see https://pkg.go.dev/crypto/x509/#DecryptPEMBlock
    **/
    static public inline function decryptPEMBlock(_b:go.Ref<go._internal.encoding.pem.Pem_block.Block>, _password:go.Slice<go.GoUInt8>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.crypto.x509.X509_decryptpemblock.decryptPEMBlock(_b, _password);
    /**
        * EncryptPEMBlock returns a PEM block of the specified type holding the
        * given DER encoded data encrypted with the specified algorithm and
        * password according to RFC 1423.
        * 
        * Deprecated: Legacy PEM encryption as specified in RFC 1423 is insecure by
        * design. Since it does not authenticate the ciphertext, it is vulnerable to
        * padding oracle attacks that can let an attacker recover the plaintext.
        * @see https://pkg.go.dev/crypto/x509/#EncryptPEMBlock
    **/
    static public inline function encryptPEMBlock(_rand:go._internal.io.Io_reader.Reader, _blockType:go.GoString, _data:go.Slice<go.GoUInt8>, _password:go.Slice<go.GoUInt8>, _alg:PEMCipher):{ var _0 : go.Ref<go._internal.encoding.pem.Pem_block.Block>; var _1 : go.Error; } return go._internal.crypto.x509.X509_encryptpemblock.encryptPEMBlock(_rand, _blockType, _data, _password, _alg);
    /**
        * ParsePKCS1PrivateKey parses an RSA private key in PKCS #1, ASN.1 DER form.
        * 
        * This kind of key is commonly encoded in PEM blocks of type "RSA PRIVATE KEY".
        * @see https://pkg.go.dev/crypto/x509/#ParsePKCS1PrivateKey
    **/
    static public inline function parsePKCS1PrivateKey(_der:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>; var _1 : go.Error; } return go._internal.crypto.x509.X509_parsepkcs1privatekey.parsePKCS1PrivateKey(_der);
    /**
        * MarshalPKCS1PrivateKey converts an RSA private key to PKCS #1, ASN.1 DER form.
        * 
        * This kind of key is commonly encoded in PEM blocks of type "RSA PRIVATE KEY".
        * For a more flexible key format which is not RSA specific, use
        * MarshalPKCS8PrivateKey.
        * @see https://pkg.go.dev/crypto/x509/#MarshalPKCS1PrivateKey
    **/
    static public inline function marshalPKCS1PrivateKey(_key:go.Ref<go._internal.crypto.rsa.Rsa_privatekey.PrivateKey>):go.Slice<go.GoUInt8> return go._internal.crypto.x509.X509_marshalpkcs1privatekey.marshalPKCS1PrivateKey(_key);
    /**
        * ParsePKCS1PublicKey parses an RSA public key in PKCS #1, ASN.1 DER form.
        * 
        * This kind of key is commonly encoded in PEM blocks of type "RSA PUBLIC KEY".
        * @see https://pkg.go.dev/crypto/x509/#ParsePKCS1PublicKey
    **/
    static public inline function parsePKCS1PublicKey(_der:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>; var _1 : go.Error; } return go._internal.crypto.x509.X509_parsepkcs1publickey.parsePKCS1PublicKey(_der);
    /**
        * MarshalPKCS1PublicKey converts an RSA public key to PKCS #1, ASN.1 DER form.
        * 
        * This kind of key is commonly encoded in PEM blocks of type "RSA PUBLIC KEY".
        * @see https://pkg.go.dev/crypto/x509/#MarshalPKCS1PublicKey
    **/
    static public inline function marshalPKCS1PublicKey(_key:go.Ref<go._internal.crypto.rsa.Rsa_publickey.PublicKey>):go.Slice<go.GoUInt8> return go._internal.crypto.x509.X509_marshalpkcs1publickey.marshalPKCS1PublicKey(_key);
    /**
        * ParsePKCS8PrivateKey parses an unencrypted private key in PKCS #8, ASN.1 DER form.
        * 
        * It returns a *rsa.PrivateKey, an *ecdsa.PrivateKey, an ed25519.PrivateKey (not
        * a pointer), or an *ecdh.PrivateKey (for X25519). More types might be supported
        * in the future.
        * 
        * This kind of key is commonly encoded in PEM blocks of type "PRIVATE KEY".
        * @see https://pkg.go.dev/crypto/x509/#ParsePKCS8PrivateKey
    **/
    static public inline function parsePKCS8PrivateKey(_der:go.Slice<go.GoUInt8>):{ var _0 : go.AnyInterface; var _1 : go.Error; } return go._internal.crypto.x509.X509_parsepkcs8privatekey.parsePKCS8PrivateKey(_der);
    /**
        * MarshalPKCS8PrivateKey converts a private key to PKCS #8, ASN.1 DER form.
        * 
        * The following key types are currently supported: *rsa.PrivateKey,
        * *ecdsa.PrivateKey, ed25519.PrivateKey (not a pointer), and *ecdh.PrivateKey.
        * Unsupported key types result in an error.
        * 
        * This kind of key is commonly encoded in PEM blocks of type "PRIVATE KEY".
        * @see https://pkg.go.dev/crypto/x509/#MarshalPKCS8PrivateKey
    **/
    static public inline function marshalPKCS8PrivateKey(_key:go.AnyInterface):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.crypto.x509.X509_marshalpkcs8privatekey.marshalPKCS8PrivateKey(_key);
    /**
        * SetFallbackRoots sets the roots to use during certificate verification, if no
        * custom roots are specified and a platform verifier or a system certificate
        * pool is not available (for instance in a container which does not have a root
        * certificate bundle). SetFallbackRoots will panic if roots is nil.
        * 
        * SetFallbackRoots may only be called once, if called multiple times it will
        * panic.
        * 
        * The fallback behavior can be forced on all platforms, even when there is a
        * system certificate pool, by setting GODEBUG=x509usefallbackroots=1 (note that
        * on Windows and macOS this will disable usage of the platform verification
        * APIs and cause the pure Go verifier to be used). Setting
        * x509usefallbackroots=1 without calling SetFallbackRoots has no effect.
        * @see https://pkg.go.dev/crypto/x509/#SetFallbackRoots
    **/
    static public inline function setFallbackRoots(_roots:go.Ref<go._internal.crypto.x509.X509_certpool.CertPool>):Void go._internal.crypto.x509.X509_setfallbackroots.setFallbackRoots(_roots);
    /**
        * ParseECPrivateKey parses an EC private key in SEC 1, ASN.1 DER form.
        * 
        * This kind of key is commonly encoded in PEM blocks of type "EC PRIVATE KEY".
        * @see https://pkg.go.dev/crypto/x509/#ParseECPrivateKey
    **/
    static public inline function parseECPrivateKey(_der:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.ecdsa.Ecdsa_privatekey.PrivateKey>; var _1 : go.Error; } return go._internal.crypto.x509.X509_parseecprivatekey.parseECPrivateKey(_der);
    /**
        * MarshalECPrivateKey converts an EC private key to SEC 1, ASN.1 DER form.
        * 
        * This kind of key is commonly encoded in PEM blocks of type "EC PRIVATE KEY".
        * For a more flexible key format which is not EC specific, use
        * MarshalPKCS8PrivateKey.
        * @see https://pkg.go.dev/crypto/x509/#MarshalECPrivateKey
    **/
    static public inline function marshalECPrivateKey(_key:go.Ref<go._internal.crypto.ecdsa.Ecdsa_privatekey.PrivateKey>):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.crypto.x509.X509_marshalecprivatekey.marshalECPrivateKey(_key);
    /**
        * ParsePKIXPublicKey parses a public key in PKIX, ASN.1 DER form. The encoded
        * public key is a SubjectPublicKeyInfo structure (see RFC 5280, Section 4.1).
        * 
        * It returns a *rsa.PublicKey, *dsa.PublicKey, *ecdsa.PublicKey,
        * ed25519.PublicKey (not a pointer), or *ecdh.PublicKey (for X25519).
        * More types might be supported in the future.
        * 
        * This kind of key is commonly encoded in PEM blocks of type "PUBLIC KEY".
        * @see https://pkg.go.dev/crypto/x509/#ParsePKIXPublicKey
    **/
    static public inline function parsePKIXPublicKey(_derBytes:go.Slice<go.GoUInt8>):{ var _0 : go.AnyInterface; var _1 : go.Error; } return go._internal.crypto.x509.X509_parsepkixpublickey.parsePKIXPublicKey(_derBytes);
    /**
        * MarshalPKIXPublicKey converts a public key to PKIX, ASN.1 DER form.
        * The encoded public key is a SubjectPublicKeyInfo structure
        * (see RFC 5280, Section 4.1).
        * 
        * The following key types are currently supported: *rsa.PublicKey,
        * *ecdsa.PublicKey, ed25519.PublicKey (not a pointer), and *ecdh.PublicKey.
        * Unsupported key types result in an error.
        * 
        * This kind of key is commonly encoded in PEM blocks of type "PUBLIC KEY".
        * @see https://pkg.go.dev/crypto/x509/#MarshalPKIXPublicKey
    **/
    static public inline function marshalPKIXPublicKey(_pub:go.AnyInterface):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.crypto.x509.X509_marshalpkixpublickey.marshalPKIXPublicKey(_pub);
    /**
        * CreateCertificate creates a new X.509 v3 certificate based on a template.
        * The following members of template are currently used:
        * 
        *   - AuthorityKeyId
        *   - BasicConstraintsValid
        *   - CRLDistributionPoints
        *   - DNSNames
        *   - EmailAddresses
        *   - ExcludedDNSDomains
        *   - ExcludedEmailAddresses
        *   - ExcludedIPRanges
        *   - ExcludedURIDomains
        *   - ExtKeyUsage
        *   - ExtraExtensions
        *   - IPAddresses
        *   - IsCA
        *   - IssuingCertificateURL
        *   - KeyUsage
        *   - MaxPathLen
        *   - MaxPathLenZero
        *   - NotAfter
        *   - NotBefore
        *   - OCSPServer
        *   - PermittedDNSDomains
        *   - PermittedDNSDomainsCritical
        *   - PermittedEmailAddresses
        *   - PermittedIPRanges
        *   - PermittedURIDomains
        *   - PolicyIdentifiers
        *   - SerialNumber
        *   - SignatureAlgorithm
        *   - Subject
        *   - SubjectKeyId
        *   - URIs
        *   - UnknownExtKeyUsage
        * 
        * The certificate is signed by parent. If parent is equal to template then the
        * certificate is self-signed. The parameter pub is the public key of the
        * certificate to be generated and priv is the private key of the signer.
        * 
        * The returned slice is the certificate in DER encoding.
        * 
        * The currently supported key types are *rsa.PublicKey, *ecdsa.PublicKey and
        * ed25519.PublicKey. pub must be a supported key type, and priv must be a
        * crypto.Signer with a supported public key.
        * 
        * The AuthorityKeyId will be taken from the SubjectKeyId of parent, if any,
        * unless the resulting certificate is self-signed. Otherwise the value from
        * template will be used.
        * 
        * If SubjectKeyId from template is empty and the template is a CA, SubjectKeyId
        * will be generated from the hash of the public key.
        * @see https://pkg.go.dev/crypto/x509/#CreateCertificate
    **/
    static public inline function createCertificate(_rand:go._internal.io.Io_reader.Reader, _template:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _parent:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _pub:go.AnyInterface, _priv:go.AnyInterface):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.crypto.x509.X509_createcertificate.createCertificate(_rand, _template, _parent, _pub, _priv);
    /**
        * ParseCRL parses a CRL from the given bytes. It's often the case that PEM
        * encoded CRLs will appear where they should be DER encoded, so this function
        * will transparently handle PEM encoding as long as there isn't any leading
        * garbage.
        * 
        * Deprecated: Use ParseRevocationList instead.
        * @see https://pkg.go.dev/crypto/x509/#ParseCRL
    **/
    static public inline function parseCRL(_crlBytes:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.x509.pkix.Pkix_certificatelist.CertificateList>; var _1 : go.Error; } return go._internal.crypto.x509.X509_parsecrl.parseCRL(_crlBytes);
    /**
        * ParseDERCRL parses a DER encoded CRL from the given bytes.
        * 
        * Deprecated: Use ParseRevocationList instead.
        * @see https://pkg.go.dev/crypto/x509/#ParseDERCRL
    **/
    static public inline function parseDERCRL(_derBytes:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.x509.pkix.Pkix_certificatelist.CertificateList>; var _1 : go.Error; } return go._internal.crypto.x509.X509_parsedercrl.parseDERCRL(_derBytes);
    /**
        * CreateCertificateRequest creates a new certificate request based on a
        * template. The following members of template are used:
        * 
        *   - SignatureAlgorithm
        *   - Subject
        *   - DNSNames
        *   - EmailAddresses
        *   - IPAddresses
        *   - URIs
        *   - ExtraExtensions
        *   - Attributes (deprecated)
        * 
        * priv is the private key to sign the CSR with, and the corresponding public
        * key will be included in the CSR. It must implement crypto.Signer and its
        * Public() method must return a *rsa.PublicKey or a *ecdsa.PublicKey or a
        * ed25519.PublicKey. (A *rsa.PrivateKey, *ecdsa.PrivateKey or
        * ed25519.PrivateKey satisfies this.)
        * 
        * The returned slice is the certificate request in DER encoding.
        * @see https://pkg.go.dev/crypto/x509/#CreateCertificateRequest
    **/
    static public inline function createCertificateRequest(_rand:go._internal.io.Io_reader.Reader, _template:go.Ref<go._internal.crypto.x509.X509_certificaterequest.CertificateRequest>, _priv:go.AnyInterface):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.crypto.x509.X509_createcertificaterequest.createCertificateRequest(_rand, _template, _priv);
    /**
        * ParseCertificateRequest parses a single certificate request from the
        * given ASN.1 DER data.
        * @see https://pkg.go.dev/crypto/x509/#ParseCertificateRequest
    **/
    static public inline function parseCertificateRequest(_asn1Data:go.Slice<go.GoUInt8>):{ var _0 : go.Ref<go._internal.crypto.x509.X509_certificaterequest.CertificateRequest>; var _1 : go.Error; } return go._internal.crypto.x509.X509_parsecertificaterequest.parseCertificateRequest(_asn1Data);
    /**
        * CreateRevocationList creates a new X.509 v2 Certificate Revocation List,
        * according to RFC 5280, based on template.
        * 
        * The CRL is signed by priv which should be the private key associated with
        * the public key in the issuer certificate.
        * 
        * The issuer may not be nil, and the crlSign bit must be set in KeyUsage in
        * order to use it as a CRL issuer.
        * 
        * The issuer distinguished name CRL field and authority key identifier
        * extension are populated using the issuer certificate. issuer must have
        * SubjectKeyId set.
        * @see https://pkg.go.dev/crypto/x509/#CreateRevocationList
    **/
    static public inline function createRevocationList(_rand:go._internal.io.Io_reader.Reader, _template:go.Ref<go._internal.crypto.x509.X509_revocationlist.RevocationList>, _issuer:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>, _priv:go._internal.crypto.Crypto_signer.Signer):{ var _0 : go.Slice<go.GoUInt8>; var _1 : go.Error; } return go._internal.crypto.x509.X509_createrevocationlist.createRevocationList(_rand, _template, _issuer, _priv);
}
