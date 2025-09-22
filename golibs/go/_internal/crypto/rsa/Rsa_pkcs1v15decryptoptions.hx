package go._internal.crypto.rsa;
import go._internal.errors.Errors;
import go._internal.math.big.Big;
import go._internal.crypto.internal.randutil.Randutil;
import go._internal.crypto.internal.boring.Boring;
import go._internal.crypto.subtle.Subtle;
import go._internal.io.Io;
import go._internal.bytes.Bytes;
import go._internal.crypto.internal.boring.bbig.Bbig;
import go._internal.crypto.internal.bigmod.Bigmod;
import go._internal.math.Math;
import go._internal.crypto.rand.Rand;
@:structInit @:using(go._internal.crypto.rsa.Rsa_pkcs1v15decryptoptions_static_extension.PKCS1v15DecryptOptions_static_extension) @:using(go._internal.crypto.rsa.Rsa_pkcs1v15decryptoptions_static_extension.PKCS1v15DecryptOptions_static_extension) class PKCS1v15DecryptOptions {
    public var sessionKeyLen : go.GoInt = 0;
    public function new(?sessionKeyLen:go.GoInt) {
        if (sessionKeyLen != null) this.sessionKeyLen = sessionKeyLen;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "sessionKeyLen", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }])));
    public function __copy__() {
        return new PKCS1v15DecryptOptions(sessionKeyLen);
    }
}
