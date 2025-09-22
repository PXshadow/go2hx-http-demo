package go._internal.crypto.tls;
import go._internal.internal.cpu.Cpu;
import go._internal.errors.Errors;
import go._internal.internal.godebug.Godebug;
import go._internal.fmt.Fmt;
import go._internal.crypto.ecdsa.Ecdsa;
import go._internal.crypto.ed25519.Ed25519;
import go._internal.crypto.rsa.Rsa;
import go._internal.io.Io;
import go._internal.crypto.elliptic.Elliptic;
import go._internal.crypto.rc4.Rc4;
import go._internal.crypto.des.Des;
import go._internal.crypto.cipher.Cipher;
import go._internal.crypto.aes.Aes;
import go._internal.crypto.sha1.Sha1;
import go._internal.crypto.hmac.Hmac;
import go._internal.crypto.sha256.Sha256;
import go._internal.crypto.internal.boring.Boring;
import _internal.golangdotorg.x.crypto.chacha20poly1305.Chacha20poly1305;
import go._internal.container.list.List;
import go._internal.strconv.Strconv;
import go._internal.strings.Strings;
import go._internal.net.Net;
import go._internal.bytes.Bytes;
import go._internal.crypto.md5.Md5;
import go._internal.crypto.ecdh.Ecdh;
import go._internal.crypto.sha512.Sha512;
import go._internal.context.Context;
import go._internal.os.Os;
import go._internal.encoding.pem.Pem;
import go._internal.crypto.x509.X509;
import go._internal.runtime.Runtime;
import _internal.golangdotorg.x.crypto.hkdf.Hkdf;
import go._internal.crypto.rand.Rand;
import go._internal.time.Time;
import go._internal.crypto.subtle.Subtle;
import go._internal.encoding.binary.Binary;
import _internal.golangdotorg.x.crypto.cryptobyte.Cryptobyte;
@:structInit @:using(go._internal.crypto.tls.Tls_t_cacheentry_static_extension.T_cacheEntry_static_extension) @:using(go._internal.crypto.tls.Tls_t_cacheentry_static_extension.T_cacheEntry_static_extension) class T_cacheEntry {
    public var _refs : go._internal.sync.atomic_.Atomic__int64_.Int64_ = ({} : go._internal.sync.atomic_.Atomic__int64_.Int64_);
    public var _cert : go.Ref<go._internal.crypto.x509.X509_certificate.Certificate> = (null : go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>);
    public function new(?_refs:go._internal.sync.atomic_.Atomic__int64_.Int64_, ?_cert:go.Ref<go._internal.crypto.x509.X509_certificate.Certificate>) {
        if (_refs != null) this._refs = _refs;
        if (_cert != null) this._cert = _cert;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "_refs", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotsyncdotatomic_dotatomic__int64_dotint64_.__type__godot_internaldotsyncdotatomic_dotAtomic__int64_dotInt64_ }, optional : false }, { name : "_cert", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotx509dotx509_certificatedotcertificate.__type__godot_internaldotcryptodotx509dotX509_certificatedotCertificate }) }, optional : false }])));
    public function __copy__() {
        return new T_cacheEntry(_refs, _cert);
    }
}
