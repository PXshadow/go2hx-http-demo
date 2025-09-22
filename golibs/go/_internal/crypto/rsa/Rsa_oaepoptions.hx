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
@:structInit @:using(go._internal.crypto.rsa.Rsa_oaepoptions_static_extension.OAEPOptions_static_extension) @:using(go._internal.crypto.rsa.Rsa_oaepoptions_static_extension.OAEPOptions_static_extension) class OAEPOptions {
    public var hash : go._internal.crypto.Crypto_hash.Hash = ((0 : go.GoUInt) : go._internal.crypto.Crypto_hash.Hash);
    public var mGFHash : go._internal.crypto.Crypto_hash.Hash = ((0 : go.GoUInt) : go._internal.crypto.Crypto_hash.Hash);
    public var label : go.Slice<go.GoUInt8> = (null : go.Slice<go.GoUInt8>);
    public function new(?hash:go._internal.crypto.Crypto_hash.Hash, ?mGFHash:go._internal.crypto.Crypto_hash.Hash, ?label:go.Slice<go.GoUInt8>) {
        if (hash != null) this.hash = hash;
        if (mGFHash != null) this.mGFHash = mGFHash;
        if (label != null) this.label = label;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "hash", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_hashdothash.__type__godot_internaldotcryptodotCrypto_hashdotHash }, optional : false }, { name : "mGFHash", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_hashdothash.__type__godot_internaldotcryptodotCrypto_hashdotHash }, optional : false }, { name : "label", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.basic(uint8_kind) }) }, optional : false }])));
    public function __copy__() {
        return new OAEPOptions(hash, mGFHash, label);
    }
}
