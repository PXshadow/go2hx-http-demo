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
@:structInit @:using(go._internal.crypto.rsa.Rsa_pssoptions_static_extension.PSSOptions_static_extension) @:using(go._internal.crypto.rsa.Rsa_pssoptions_static_extension.PSSOptions_static_extension) class PSSOptions {
    public var saltLength : go.GoInt = 0;
    public var hash : go._internal.crypto.Crypto_hash.Hash = ((0 : go.GoUInt) : go._internal.crypto.Crypto_hash.Hash);
    public function new(?saltLength:go.GoInt, ?hash:go._internal.crypto.Crypto_hash.Hash) {
        if (saltLength != null) this.saltLength = saltLength;
        if (hash != null) this.hash = hash;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "saltLength", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(int_kind) }, optional : false }, { name : "hash", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_hashdothash.__type__godot_internaldotcryptodotCrypto_hashdotHash }, optional : false }])));
    public function __copy__() {
        return new PSSOptions(saltLength, hash);
    }
}
