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
var _hashToPSSParameters : go.GoMap<go._internal.crypto.Crypto_hash.Hash, go._internal.encoding.asn1.Asn1_rawvalue.RawValue> = ({
        final x = new go.GoMap.GoIntMap<go._internal.encoding.asn1.Asn1_rawvalue.RawValue>();
        x.__defaultValue__ = () -> ({} : go._internal.encoding.asn1.Asn1_rawvalue.RawValue);
        x.set((5u32 : go._internal.crypto.Crypto_hash.Hash), ({ fullBytes : (new go.Slice<go.GoUInt8>(54, 54, ...[
(48 : go.GoUInt8),
(52 : go.GoUInt8),
(160 : go.GoUInt8),
(15 : go.GoUInt8),
(48 : go.GoUInt8),
(13 : go.GoUInt8),
(6 : go.GoUInt8),
(9 : go.GoUInt8),
(96 : go.GoUInt8),
(134 : go.GoUInt8),
(72 : go.GoUInt8),
(1 : go.GoUInt8),
(101 : go.GoUInt8),
(3 : go.GoUInt8),
(4 : go.GoUInt8),
(2 : go.GoUInt8),
(1 : go.GoUInt8),
(5 : go.GoUInt8),
(0 : go.GoUInt8),
(161 : go.GoUInt8),
(28 : go.GoUInt8),
(48 : go.GoUInt8),
(26 : go.GoUInt8),
(6 : go.GoUInt8),
(9 : go.GoUInt8),
(42 : go.GoUInt8),
(134 : go.GoUInt8),
(72 : go.GoUInt8),
(134 : go.GoUInt8),
(247 : go.GoUInt8),
(13 : go.GoUInt8),
(1 : go.GoUInt8),
(1 : go.GoUInt8),
(8 : go.GoUInt8),
(48 : go.GoUInt8),
(13 : go.GoUInt8),
(6 : go.GoUInt8),
(9 : go.GoUInt8),
(96 : go.GoUInt8),
(134 : go.GoUInt8),
(72 : go.GoUInt8),
(1 : go.GoUInt8),
(101 : go.GoUInt8),
(3 : go.GoUInt8),
(4 : go.GoUInt8),
(2 : go.GoUInt8),
(1 : go.GoUInt8),
(5 : go.GoUInt8),
(0 : go.GoUInt8),
(162 : go.GoUInt8),
(3 : go.GoUInt8),
(2 : go.GoUInt8),
(1 : go.GoUInt8),
(32 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>) } : go._internal.encoding.asn1.Asn1_rawvalue.RawValue));
x.set((6u32 : go._internal.crypto.Crypto_hash.Hash), ({ fullBytes : (new go.Slice<go.GoUInt8>(54, 54, ...[
(48 : go.GoUInt8),
(52 : go.GoUInt8),
(160 : go.GoUInt8),
(15 : go.GoUInt8),
(48 : go.GoUInt8),
(13 : go.GoUInt8),
(6 : go.GoUInt8),
(9 : go.GoUInt8),
(96 : go.GoUInt8),
(134 : go.GoUInt8),
(72 : go.GoUInt8),
(1 : go.GoUInt8),
(101 : go.GoUInt8),
(3 : go.GoUInt8),
(4 : go.GoUInt8),
(2 : go.GoUInt8),
(2 : go.GoUInt8),
(5 : go.GoUInt8),
(0 : go.GoUInt8),
(161 : go.GoUInt8),
(28 : go.GoUInt8),
(48 : go.GoUInt8),
(26 : go.GoUInt8),
(6 : go.GoUInt8),
(9 : go.GoUInt8),
(42 : go.GoUInt8),
(134 : go.GoUInt8),
(72 : go.GoUInt8),
(134 : go.GoUInt8),
(247 : go.GoUInt8),
(13 : go.GoUInt8),
(1 : go.GoUInt8),
(1 : go.GoUInt8),
(8 : go.GoUInt8),
(48 : go.GoUInt8),
(13 : go.GoUInt8),
(6 : go.GoUInt8),
(9 : go.GoUInt8),
(96 : go.GoUInt8),
(134 : go.GoUInt8),
(72 : go.GoUInt8),
(1 : go.GoUInt8),
(101 : go.GoUInt8),
(3 : go.GoUInt8),
(4 : go.GoUInt8),
(2 : go.GoUInt8),
(2 : go.GoUInt8),
(5 : go.GoUInt8),
(0 : go.GoUInt8),
(162 : go.GoUInt8),
(3 : go.GoUInt8),
(2 : go.GoUInt8),
(1 : go.GoUInt8),
(48 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>) } : go._internal.encoding.asn1.Asn1_rawvalue.RawValue));
x.set((7u32 : go._internal.crypto.Crypto_hash.Hash), ({ fullBytes : (new go.Slice<go.GoUInt8>(54, 54, ...[
(48 : go.GoUInt8),
(52 : go.GoUInt8),
(160 : go.GoUInt8),
(15 : go.GoUInt8),
(48 : go.GoUInt8),
(13 : go.GoUInt8),
(6 : go.GoUInt8),
(9 : go.GoUInt8),
(96 : go.GoUInt8),
(134 : go.GoUInt8),
(72 : go.GoUInt8),
(1 : go.GoUInt8),
(101 : go.GoUInt8),
(3 : go.GoUInt8),
(4 : go.GoUInt8),
(2 : go.GoUInt8),
(3 : go.GoUInt8),
(5 : go.GoUInt8),
(0 : go.GoUInt8),
(161 : go.GoUInt8),
(28 : go.GoUInt8),
(48 : go.GoUInt8),
(26 : go.GoUInt8),
(6 : go.GoUInt8),
(9 : go.GoUInt8),
(42 : go.GoUInt8),
(134 : go.GoUInt8),
(72 : go.GoUInt8),
(134 : go.GoUInt8),
(247 : go.GoUInt8),
(13 : go.GoUInt8),
(1 : go.GoUInt8),
(1 : go.GoUInt8),
(8 : go.GoUInt8),
(48 : go.GoUInt8),
(13 : go.GoUInt8),
(6 : go.GoUInt8),
(9 : go.GoUInt8),
(96 : go.GoUInt8),
(134 : go.GoUInt8),
(72 : go.GoUInt8),
(1 : go.GoUInt8),
(101 : go.GoUInt8),
(3 : go.GoUInt8),
(4 : go.GoUInt8),
(2 : go.GoUInt8),
(3 : go.GoUInt8),
(5 : go.GoUInt8),
(0 : go.GoUInt8),
(162 : go.GoUInt8),
(3 : go.GoUInt8),
(2 : go.GoUInt8),
(1 : go.GoUInt8),
(64 : go.GoUInt8)]).__setNumber32__() : go.Slice<go.GoUInt8>) } : go._internal.encoding.asn1.Asn1_rawvalue.RawValue));
        x;
    } : go.GoMap<go._internal.crypto.Crypto_hash.Hash, go._internal.encoding.asn1.Asn1_rawvalue.RawValue>);
