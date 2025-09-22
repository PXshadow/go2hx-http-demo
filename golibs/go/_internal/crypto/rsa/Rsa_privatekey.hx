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
@:structInit @:using(go._internal.crypto.rsa.Rsa_privatekey_static_extension.PrivateKey_static_extension) @:using(go._internal.crypto.rsa.Rsa_privatekey_static_extension.PrivateKey_static_extension) class PrivateKey {
    @:embedded
    public var publicKey : go._internal.crypto.rsa.Rsa_publickey.PublicKey = ({} : go._internal.crypto.rsa.Rsa_publickey.PublicKey);
    public var d : go.Ref<go._internal.math.big.Big_int_.Int_> = (null : go.Ref<go._internal.math.big.Big_int_.Int_>);
    public var primes : go.Slice<go.Ref<go._internal.math.big.Big_int_.Int_>> = (null : go.Slice<go.Ref<go._internal.math.big.Big_int_.Int_>>);
    public var precomputed : go._internal.crypto.rsa.Rsa_precomputedvalues.PrecomputedValues = ({} : go._internal.crypto.rsa.Rsa_precomputedvalues.PrecomputedValues);
    public function new(?publicKey:go._internal.crypto.rsa.Rsa_publickey.PublicKey, ?d:go.Ref<go._internal.math.big.Big_int_.Int_>, ?primes:go.Slice<go.Ref<go._internal.math.big.Big_int_.Int_>>, ?precomputed:go._internal.crypto.rsa.Rsa_precomputedvalues.PrecomputedValues) {
        if (publicKey != null) this.publicKey = publicKey;
        if (d != null) this.d = d;
        if (primes != null) this.primes = primes;
        if (precomputed != null) this.precomputed = precomputed;
    }
    public function __underlying__() return new go.AnyInterface(this, new go._internal.internal.reflect.Reflect._Type(go._internal.internal.reflect.GoType.structType([{ name : "publicKey", embedded : true, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_publickeydotpublickey.__type__godot_internaldotcryptodotrsadotRsa_publickeydotPublicKey }, optional : false }, { name : "d", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }) }, optional : false }, { name : "primes", embedded : false, tag : "", type : { get : () -> go._internal.internal.reflect.GoType.sliceType({ get : () -> go._internal.internal.reflect.GoType.refType({ get : () -> _internal.gotype.Gotype___type__godot_internaldotmathdotbigdotbig_int_dotint_.__type__godot_internaldotmathdotbigdotBig_int_dotInt_ }) }) }, optional : false }, { name : "precomputed", embedded : false, tag : "", type : { get : () -> _internal.gotype.Gotype___type__godot_internaldotcryptodotrsadotrsa_precomputedvaluesdotprecomputedvalues.__type__godot_internaldotcryptodotrsadotRsa_precomputedvaluesdotPrecomputedValues }, optional : false }])));
    public var size(get, never) : () -> go.GoInt;
    @:embedded
    @:embeddededffieldsffun
    @:embeddededffieldsffun
    public function get_size():() -> go.GoInt return @:check32 this.publicKey.size;
    public function __copy__() {
        return new PrivateKey(publicKey, d, primes, precomputed);
    }
}
