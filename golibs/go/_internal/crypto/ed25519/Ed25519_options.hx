package go._internal.crypto.ed25519;
import go._internal.crypto.rand.Rand;
import go._internal.io.Io;
import go._internal.strconv.Strconv;
import go._internal.crypto.sha512.Sha512;
import go._internal.crypto.internal.edwards25519.Edwards25519;
import go._internal.errors.Errors;
import go._internal.bytes.Bytes;
import go._internal.crypto.subtle.Subtle;
@:structInit @:using(go._internal.crypto.ed25519.Ed25519_options_static_extension.Options_static_extension) @:using(go._internal.crypto.ed25519.Ed25519_options_static_extension.Options_static_extension) class Options {
    public var hash : go._internal.crypto.Crypto_hash.Hash = ((0 : go.GoUInt) : go._internal.crypto.Crypto_hash.Hash);
    public var context : go.GoString = "";
    public function new(?hash:go._internal.crypto.Crypto_hash.Hash, ?context:go.GoString) {
        if (hash != null) this.hash = hash;
        if (context != null) this.context = context;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "hash", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotcrypto_hashdothash.__type__godot_internaldotcryptodotCrypto_hashdotHash }, optional : false }, { name : "context", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.basic(string_kind) }, optional : false }])));
    public function __copy__() {
        return new Options(hash, context);
    }
}
