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
var _extKeyUsageOIDs : go.Slice<go._internal.crypto.x509.X509_t__struct_29.T__struct_29> = (new go.Slice<go._internal.crypto.x509.X509_t__struct_29.T__struct_29>(14, 14, ...[
({ _extKeyUsage : (0 : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage), _oid : go._internal.crypto.x509.X509__oidextkeyusageany._oidExtKeyUsageAny } : go._internal.crypto.x509.X509_t__struct_29.T__struct_29),
({ _extKeyUsage : (1 : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage), _oid : go._internal.crypto.x509.X509__oidextkeyusageserverauth._oidExtKeyUsageServerAuth } : go._internal.crypto.x509.X509_t__struct_29.T__struct_29),
({ _extKeyUsage : (2 : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage), _oid : go._internal.crypto.x509.X509__oidextkeyusageclientauth._oidExtKeyUsageClientAuth } : go._internal.crypto.x509.X509_t__struct_29.T__struct_29),
({ _extKeyUsage : (3 : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage), _oid : go._internal.crypto.x509.X509__oidextkeyusagecodesigning._oidExtKeyUsageCodeSigning } : go._internal.crypto.x509.X509_t__struct_29.T__struct_29),
({ _extKeyUsage : (4 : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage), _oid : go._internal.crypto.x509.X509__oidextkeyusageemailprotection._oidExtKeyUsageEmailProtection } : go._internal.crypto.x509.X509_t__struct_29.T__struct_29),
({ _extKeyUsage : (5 : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage), _oid : go._internal.crypto.x509.X509__oidextkeyusageipsecendsystem._oidExtKeyUsageIPSECEndSystem } : go._internal.crypto.x509.X509_t__struct_29.T__struct_29),
({ _extKeyUsage : (6 : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage), _oid : go._internal.crypto.x509.X509__oidextkeyusageipsectunnel._oidExtKeyUsageIPSECTunnel } : go._internal.crypto.x509.X509_t__struct_29.T__struct_29),
({ _extKeyUsage : (7 : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage), _oid : go._internal.crypto.x509.X509__oidextkeyusageipsecuser._oidExtKeyUsageIPSECUser } : go._internal.crypto.x509.X509_t__struct_29.T__struct_29),
({ _extKeyUsage : (8 : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage), _oid : go._internal.crypto.x509.X509__oidextkeyusagetimestamping._oidExtKeyUsageTimeStamping } : go._internal.crypto.x509.X509_t__struct_29.T__struct_29),
({ _extKeyUsage : (9 : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage), _oid : go._internal.crypto.x509.X509__oidextkeyusageocspsigning._oidExtKeyUsageOCSPSigning } : go._internal.crypto.x509.X509_t__struct_29.T__struct_29),
({ _extKeyUsage : (10 : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage), _oid : go._internal.crypto.x509.X509__oidextkeyusagemicrosoftservergatedcrypto._oidExtKeyUsageMicrosoftServerGatedCrypto } : go._internal.crypto.x509.X509_t__struct_29.T__struct_29),
({ _extKeyUsage : (11 : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage), _oid : go._internal.crypto.x509.X509__oidextkeyusagenetscapeservergatedcrypto._oidExtKeyUsageNetscapeServerGatedCrypto } : go._internal.crypto.x509.X509_t__struct_29.T__struct_29),
({ _extKeyUsage : (12 : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage), _oid : go._internal.crypto.x509.X509__oidextkeyusagemicrosoftcommercialcodesigning._oidExtKeyUsageMicrosoftCommercialCodeSigning } : go._internal.crypto.x509.X509_t__struct_29.T__struct_29),
({ _extKeyUsage : (13 : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage), _oid : go._internal.crypto.x509.X509__oidextkeyusagemicrosoftkernelcodesigning._oidExtKeyUsageMicrosoftKernelCodeSigning } : go._internal.crypto.x509.X509_t__struct_29.T__struct_29)].concat([for (i in 14 ... (14 > 14 ? 14 : 14 : go.GoInt).toBasic()) ({ _extKeyUsage : ((0 : go.GoInt) : go._internal.crypto.x509.X509_extkeyusage.ExtKeyUsage), _oid : (new go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier(0, 0) : go._internal.encoding.asn1.Asn1_objectidentifier.ObjectIdentifier) } : go._internal.crypto.x509.X509_t__struct_29.T__struct_29)])) : go.Slice<go._internal.crypto.x509.X509_t__struct_29.T__struct_29>);
