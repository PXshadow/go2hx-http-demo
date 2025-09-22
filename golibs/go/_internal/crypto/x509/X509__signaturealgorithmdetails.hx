package go._internal.crypto.x509;
import go._internal.crypto.des.Des;
import go._internal.crypto.aes.Aes;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.unicode.utf8.Utf8;
import go._internal.unicode.utf16.Utf16;
import go._internal.fmt.Fmt;
import go._internal.bytes.Bytes;
import go._internal.encoding.asn1.Asn1;
import go._internal.crypto.elliptic.Elliptic;
import go._internal.crypto.ecdh.Ecdh;
import go._internal.net.url.Url;
import go._internal.strconv.Strconv;
import go._internal.strings.Strings;
import go._internal.net.Net;
import go._internal.encoding.hex.Hex;
import go._internal.crypto.cipher.Cipher;
import go._internal.io.Io;
import go._internal.crypto.ed25519.Ed25519;
import go._internal.os.Os;
import go._internal.path.filepath.Filepath;
import go._internal.crypto.rsa.Rsa;
import go._internal.crypto.ecdsa.Ecdsa;
import go._internal.crypto.sha1.Sha1;
import go._internal.encoding.pem.Pem;
import go._internal.crypto.sha256.Sha256;
import go._internal.crypto.md5.Md5;
import go._internal.reflect.Reflect;
import go._internal.time.Time;
var _signatureAlgorithmDetails : go.Slice<go._internal.crypto.x509.X509_t__struct_28.T__struct_28> = (new go.Slice<go._internal.crypto.x509.X509_t__struct_28.T__struct_28>(17, 17, ...[
({ _algo : (1 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm), _name : ("MD2-RSA" : go.GoString), _oid : go._internal.crypto.x509.X509__oidsignaturemd2withrsa._oidSignatureMD2WithRSA, _pubKeyAlgo : (1 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm), _hash : (0u32 : go._internal.crypto.Crypto_hash.Hash) } : go._internal.crypto.x509.X509_t__struct_28.T__struct_28),
({ _algo : (2 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm), _name : ("MD5-RSA" : go.GoString), _oid : go._internal.crypto.x509.X509__oidsignaturemd5withrsa._oidSignatureMD5WithRSA, _pubKeyAlgo : (1 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm), _hash : (2u32 : go._internal.crypto.Crypto_hash.Hash) } : go._internal.crypto.x509.X509_t__struct_28.T__struct_28),
({ _algo : (3 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm), _name : ("SHA1-RSA" : go.GoString), _oid : go._internal.crypto.x509.X509__oidsignaturesha1withrsa._oidSignatureSHA1WithRSA, _pubKeyAlgo : (1 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm), _hash : (3u32 : go._internal.crypto.Crypto_hash.Hash) } : go._internal.crypto.x509.X509_t__struct_28.T__struct_28),
({ _algo : (3 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm), _name : ("SHA1-RSA" : go.GoString), _oid : go._internal.crypto.x509.X509__oidisosignaturesha1withrsa._oidISOSignatureSHA1WithRSA, _pubKeyAlgo : (1 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm), _hash : (3u32 : go._internal.crypto.Crypto_hash.Hash) } : go._internal.crypto.x509.X509_t__struct_28.T__struct_28),
({ _algo : (4 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm), _name : ("SHA256-RSA" : go.GoString), _oid : go._internal.crypto.x509.X509__oidsignaturesha256withrsa._oidSignatureSHA256WithRSA, _pubKeyAlgo : (1 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm), _hash : (5u32 : go._internal.crypto.Crypto_hash.Hash) } : go._internal.crypto.x509.X509_t__struct_28.T__struct_28),
({ _algo : (5 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm), _name : ("SHA384-RSA" : go.GoString), _oid : go._internal.crypto.x509.X509__oidsignaturesha384withrsa._oidSignatureSHA384WithRSA, _pubKeyAlgo : (1 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm), _hash : (6u32 : go._internal.crypto.Crypto_hash.Hash) } : go._internal.crypto.x509.X509_t__struct_28.T__struct_28),
({ _algo : (6 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm), _name : ("SHA512-RSA" : go.GoString), _oid : go._internal.crypto.x509.X509__oidsignaturesha512withrsa._oidSignatureSHA512WithRSA, _pubKeyAlgo : (1 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm), _hash : (7u32 : go._internal.crypto.Crypto_hash.Hash) } : go._internal.crypto.x509.X509_t__struct_28.T__struct_28),
({ _algo : (13 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm), _name : ("SHA256-RSAPSS" : go.GoString), _oid : go._internal.crypto.x509.X509__oidsignaturersapss._oidSignatureRSAPSS, _pubKeyAlgo : (1 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm), _hash : (5u32 : go._internal.crypto.Crypto_hash.Hash) } : go._internal.crypto.x509.X509_t__struct_28.T__struct_28),
({ _algo : (14 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm), _name : ("SHA384-RSAPSS" : go.GoString), _oid : go._internal.crypto.x509.X509__oidsignaturersapss._oidSignatureRSAPSS, _pubKeyAlgo : (1 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm), _hash : (6u32 : go._internal.crypto.Crypto_hash.Hash) } : go._internal.crypto.x509.X509_t__struct_28.T__struct_28),
({ _algo : (15 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm), _name : ("SHA512-RSAPSS" : go.GoString), _oid : go._internal.crypto.x509.X509__oidsignaturersapss._oidSignatureRSAPSS, _pubKeyAlgo : (1 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm), _hash : (7u32 : go._internal.crypto.Crypto_hash.Hash) } : go._internal.crypto.x509.X509_t__struct_28.T__struct_28),
({ _algo : (7 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm), _name : ("DSA-SHA1" : go.GoString), _oid : go._internal.crypto.x509.X509__oidsignaturedsawithsha1._oidSignatureDSAWithSHA1, _pubKeyAlgo : (2 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm), _hash : (3u32 : go._internal.crypto.Crypto_hash.Hash) } : go._internal.crypto.x509.X509_t__struct_28.T__struct_28),
({ _algo : (8 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm), _name : ("DSA-SHA256" : go.GoString), _oid : go._internal.crypto.x509.X509__oidsignaturedsawithsha256._oidSignatureDSAWithSHA256, _pubKeyAlgo : (2 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm), _hash : (5u32 : go._internal.crypto.Crypto_hash.Hash) } : go._internal.crypto.x509.X509_t__struct_28.T__struct_28),
({ _algo : (9 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm), _name : ("ECDSA-SHA1" : go.GoString), _oid : go._internal.crypto.x509.X509__oidsignatureecdsawithsha1._oidSignatureECDSAWithSHA1, _pubKeyAlgo : (3 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm), _hash : (3u32 : go._internal.crypto.Crypto_hash.Hash) } : go._internal.crypto.x509.X509_t__struct_28.T__struct_28),
({ _algo : (10 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm), _name : ("ECDSA-SHA256" : go.GoString), _oid : go._internal.crypto.x509.X509__oidsignatureecdsawithsha256._oidSignatureECDSAWithSHA256, _pubKeyAlgo : (3 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm), _hash : (5u32 : go._internal.crypto.Crypto_hash.Hash) } : go._internal.crypto.x509.X509_t__struct_28.T__struct_28),
({ _algo : (11 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm), _name : ("ECDSA-SHA384" : go.GoString), _oid : go._internal.crypto.x509.X509__oidsignatureecdsawithsha384._oidSignatureECDSAWithSHA384, _pubKeyAlgo : (3 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm), _hash : (6u32 : go._internal.crypto.Crypto_hash.Hash) } : go._internal.crypto.x509.X509_t__struct_28.T__struct_28),
({ _algo : (12 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm), _name : ("ECDSA-SHA512" : go.GoString), _oid : go._internal.crypto.x509.X509__oidsignatureecdsawithsha512._oidSignatureECDSAWithSHA512, _pubKeyAlgo : (3 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm), _hash : (7u32 : go._internal.crypto.Crypto_hash.Hash) } : go._internal.crypto.x509.X509_t__struct_28.T__struct_28),
({ _algo : (16 : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm), _name : ("Ed25519" : go.GoString), _oid : go._internal.crypto.x509.X509__oidsignatureed25519._oidSignatureEd25519, _pubKeyAlgo : (4 : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm), _hash : (0u32 : go._internal.crypto.Crypto_hash.Hash) } : go._internal.crypto.x509.X509_t__struct_28.T__struct_28)].concat([for (i in 17 ... (17 > 17 ? 17 : 17 : go.GoInt).toBasic()) ({ _algo : ((0 : go.GoInt) : go._internal.crypto.x509.X509_signaturealgorithm.SignatureAlgorithm), _name : ("" : go.GoString), _oid : (new go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier(0, 0) : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier), _pubKeyAlgo : ((0 : go.GoInt) : go._internal.crypto.x509.X509_publickeyalgorithm.PublicKeyAlgorithm), _hash : ((0 : go.GoUInt) : go._internal.crypto.Crypto_hash.Hash) } : go._internal.crypto.x509.X509_t__struct_28.T__struct_28)])) : go.Slice<go._internal.crypto.x509.X509_t__struct_28.T__struct_28>);
